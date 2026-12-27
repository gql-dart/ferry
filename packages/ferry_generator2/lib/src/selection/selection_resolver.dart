import "package:gql/ast.dart";
import "package:gql/language.dart";

import "../schema/schema.dart";
import "resolved_selection.dart";
import "selection_merger.dart";

export "resolved_selection.dart";

class DocumentIndex {
  final DocumentNode document;
  final Map<String, FragmentDefinitionNode> fragments;
  final Map<String, OperationDefinitionNode> operations;

  DocumentIndex(this.document)
      : fragments = {
          for (final fragment
              in document.definitions.whereType<FragmentDefinitionNode>())
            fragment.name.value: fragment,
        },
        operations = {
          for (final operation
              in document.definitions.whereType<OperationDefinitionNode>())
            if (operation.name != null) operation.name!.value: operation,
        };

  FragmentDefinitionNode getFragment(String name) {
    final fragment = fragments[name];
    if (fragment == null) {
      throw StateError("Missing fragment definition for $name");
    }
    return fragment;
  }
}

class SelectionResolver {
  final SchemaIndex schema;
  final DocumentIndex documentIndex;
  final bool addTypenames;
  final SelectionMerger _merger;
  final Map<_SelectionCacheKey, ResolvedSelectionSet> _cache = {};

  SelectionResolver({
    required this.schema,
    required this.documentIndex,
    required this.addTypenames,
  }) : _merger = SelectionMerger(schema);

  ResolvedSelectionSet resolveOperation(OperationDefinitionNode operation) {
    if (operation.name == null) {
      throw StateError("Operations must be named");
    }
    final rootTypeName = schema.determineOperationTypeName(operation.type);
    return resolveSelectionSet(
      operation.selectionSet,
      rootTypeName,
      fragmentStack: const {},
    );
  }

  ResolvedSelectionSet resolveFragment(FragmentDefinitionNode fragment) {
    return resolveSelectionSet(
      fragment.selectionSet,
      fragment.typeCondition.on.name.value,
      fragmentStack: {fragment.name.value},
    );
  }

  ResolvedSelectionSet resolveSelectionSet(
    SelectionSetNode selectionSet,
    String parentTypeName, {
    required Set<String> fragmentStack,
  }) {
    final cacheKey = _SelectionCacheKey(selectionSet, parentTypeName);
    final cached = _cache[cacheKey];
    if (cached != null) {
      return cached;
    }
    final parentType = schema.lookupType(NameNode(value: parentTypeName));
    if (parentType == null) {
      throw StateError("Missing type definition for $parentTypeName");
    }

    final builder = SelectionSetBuilder(_merger, parentTypeName);

    for (final selection in selectionSet.selections) {
      if (selection is FieldNode) {
        _addFieldSelection(builder, parentType, selection, fragmentStack);
      } else if (selection is InlineFragmentNode) {
        _addInlineFragment(builder, parentTypeName, selection, fragmentStack);
      } else if (selection is FragmentSpreadNode) {
        _addFragmentSpread(builder, selection, fragmentStack);
      }
    }

    var built = builder.build();
    final needsTypename = parentType is InterfaceTypeDefinitionNode ||
        parentType is UnionTypeDefinitionNode ||
        built.inlineFragments.isNotEmpty;
    final typename = built.fields["__typename"];
    if (needsTypename && (typename == null || typename.condition != null)) {
      if (!addTypenames) {
        throw StateError(
          "Polymorphic selections require schema.add_typenames to be true.",
        );
      }
      built = built.copyWith(
        fields: {...built.fields, "__typename": _typenameField},
      );
    }
    _cache[cacheKey] = built;
    return built;
  }

  void _addFieldSelection(
    SelectionSetBuilder builder,
    TypeDefinitionNode parentType,
    FieldNode field,
    Set<String> fragmentStack,
  ) {
    final fieldDefinition =
        schema.lookupFieldDefinitionNode(parentType, field.name);
    if (fieldDefinition == null) {
      throw StateError(
        "Failed to find type for field ${field.name.value} on ${parentType.name.value}",
      );
    }

    final typeNode = fieldDefinition.type;
    final responseKey = field.alias?.value ?? field.name.value;
    final argumentsKey = _argumentsKey(field.arguments);
    ResolvedSelectionSet? nestedSelectionSet;
    String? fragmentSpreadOnlyName;

    if (field.selectionSet != null) {
      final fieldType = schema.lookupTypeDefinitionFromTypeNode(typeNode);
      if (fieldType == null) {
        throw StateError(
          "Failed to find type definition for ${field.name.value} on ${parentType.name.value}",
        );
      }
      fragmentSpreadOnlyName = _fragmentSpreadOnlyName(
        field.selectionSet!,
        fieldType.name.value,
      );
      nestedSelectionSet = resolveSelectionSet(
        field.selectionSet!,
        fieldType.name.value,
        fragmentStack: fragmentStack,
      );
    }

    builder.addField(
      FieldSelection(
        responseKey: responseKey,
        fieldName: field.name.value,
        argumentsKey: argumentsKey,
        typeNode: typeNode,
        selectionSet: nestedSelectionSet,
        fragmentSpreadOnlyName: fragmentSpreadOnlyName,
        isSynthetic: false,
        condition: _conditionFor(field.directives),
      ),
    );
  }

  void _addInlineFragment(
    SelectionSetBuilder builder,
    String parentTypeName,
    InlineFragmentNode fragment,
    Set<String> fragmentStack,
  ) {
    final typeCondition =
        fragment.typeCondition?.on.name.value ?? parentTypeName;
    final resolved = resolveSelectionSet(
      fragment.selectionSet,
      typeCondition,
      fragmentStack: fragmentStack,
    );
    final condition = _conditionFor(fragment.directives);
    builder.addWithTypeCondition(
      typeCondition,
      condition == null
          ? resolved
          : _merger.makeConditional(resolved, condition),
    );
  }

  void _addFragmentSpread(
    SelectionSetBuilder builder,
    FragmentSpreadNode spread,
    Set<String> fragmentStack,
  ) {
    final name = spread.name.value;
    if (fragmentStack.contains(name)) {
      throw StateError("Fragment spread cycle detected at $name");
    }

    final fragment = documentIndex.getFragment(name);
    final typeCondition = fragment.typeCondition.on.name.value;
    final resolved = resolveSelectionSet(
      fragment.selectionSet,
      typeCondition,
      fragmentStack: {...fragmentStack, name},
    );
    final condition = _conditionFor(spread.directives);
    final selection = condition == null
        ? resolved
        : _merger.makeConditional(resolved, condition);
    builder.addWithTypeCondition(
      typeCondition,
      selection.copyWith(
        fragmentSpreads: {...selection.fragmentSpreads, name},
        unconditionalFragmentSpreads: condition == null
            ? {...selection.unconditionalFragmentSpreads, name}
            : null,
      ),
    );
  }

  /// The name of the fragment that provides everything in [selectionSet], or
  /// null if a different class has to represent it.
  String? _fragmentSpreadOnlyName(
    SelectionSetNode selectionSet,
    String parentTypeName,
  ) {
    FragmentSpreadNode? spread;
    for (final selection in selectionSet.selections) {
      if (selection is FragmentSpreadNode) {
        if (spread != null) return null;
        spread = selection;
        continue;
      }
      if (selection is FieldNode &&
          selection.name.value == "__typename" &&
          selection.selectionSet == null) {
        continue;
      }
      return null;
    }
    if (spread == null || _conditionFor(spread.directives) != null) {
      return null;
    }
    final fragment = documentIndex.getFragment(spread.name.value);
    final appliesToAll = _merger.alwaysApplies(
      parentType: parentTypeName,
      typeCondition: fragment.typeCondition.on.name.value,
    );
    return appliesToAll ? spread.name.value : null;
  }
}

const _typenameField = FieldSelection(
  responseKey: "__typename",
  fieldName: "__typename",
  argumentsKey: "",
  typeNode: NamedTypeNode(
    name: NameNode(value: "String"),
    isNonNull: true,
  ),
  selectionSet: null,
  fragmentSpreadOnlyName: null,
  isSynthetic: true,
);

class _SelectionCacheKey {
  final SelectionSetNode selectionSet;
  final String parentTypeName;

  const _SelectionCacheKey(this.selectionSet, this.parentTypeName);

  @override
  bool operator ==(Object other) {
    return other is _SelectionCacheKey &&
        identical(selectionSet, other.selectionSet) &&
        parentTypeName == other.parentTypeName;
  }

  @override
  int get hashCode =>
      Object.hash(identityHashCode(selectionSet), parentTypeName);
}

/// Identifies the `@include` and `@skip` directives in [directives], or null if
/// there are none.
String? _conditionFor(List<DirectiveNode> directives) {
  final conditions = [
    for (final directive in directives)
      if (directive.name.value == "include" || directive.name.value == "skip")
        printNode(directive),
  ]..sort();
  return conditions.isEmpty ? null : conditions.join(" ");
}

String _argumentsKey(List<ArgumentNode> arguments) {
  if (arguments.isEmpty) return "";
  final entries = arguments
      .map(
        (argument) => MapEntry(
          argument.name.value,
          printNode(argument.value),
        ),
      )
      .toList()
    ..sort((a, b) => a.key.compareTo(b.key));
  return entries.map((entry) => "${entry.key}:${entry.value}").join(",");
}
