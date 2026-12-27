import "package:gql/ast.dart";

import "../context/generator_context.dart";
import "../schema/directives.dart";
import "../schema/schema.dart";
import "../schema/type_utils.dart";
import "../selection/selection_resolver.dart";
import "model.dart";
import "names.dart";
import "types.dart";
import "../logging/diagnostics.dart";

DocumentIR buildDocumentIr({
  required SchemaIndex schema,
  required GeneratorContext context,
  required DocumentIndex documentIndex,
}) {
  final config = context.config;
  final log = context.log;
  final resolver = SelectionResolver(
    schema: schema,
    documentIndex: documentIndex,
    addTypenames: config.shouldAddTypenames,
  );

  final directives = directiveDefinitionsOf(schema);

  final fragments = <FragmentName, FragmentIR>{};
  for (final fragment in documentIndex.fragments.values) {
    final selection = _buildSelectionSetIr(
      schema: schema,
      selectionSet: resolver.resolveFragment(fragment),
      reuseFragments: config.dataClassConfig.reuseFragments,
    );
    final variables = _fragmentVariableList(
      schema: schema,
      documentIndex: documentIndex,
      directives: directives,
      fragment: fragment,
    );

    final fragmentName = FragmentName(fragment.name.value);
    fragments[fragmentName] = FragmentIR(
      name: fragmentName,
      typeCondition: TypeName(fragment.typeCondition.on.name.value),
      selection: selection,
      usedFragments: const {},
      inlineTypes: selection.inlineFragments.keys.toSet(),
      variables: variables,
    );
  }

  for (final entry in fragments.entries.toList()) {
    final fragment = entry.value;
    fragments[entry.key] = FragmentIR(
      name: fragment.name,
      typeCondition: fragment.typeCondition,
      selection: fragment.selection,
      usedFragments: _collectUsedFragments(
        fragment.selection,
        fragments: fragments,
      ),
      inlineTypes: fragment.inlineTypes,
      variables: fragment.variables,
    );
  }

  final operations = <OperationName, OperationIR>{};
  for (final operation in documentIndex.operations.values) {
    final selection = _buildSelectionSetIr(
      schema: schema,
      selectionSet: resolver.resolveOperation(operation),
      reuseFragments: config.dataClassConfig.reuseFragments,
    );
    final usedFragments = _collectUsedFragments(
      selection,
      fragments: fragments,
    );
    final variables = operation.variableDefinitions
        .map(
          (definition) => _variableFromDefinition(
            schema: schema,
            name: definition.variable.name.value,
            typeNode: definition.type,
            hasDefaultValue: definition.defaultValue?.value != null,
          ),
        )
        .toList(growable: false);

    final operationName = OperationName(operation.name!.value);
    operations[operationName] = OperationIR(
      name: operationName,
      type: operation.type,
      rootTypeName: TypeName(
        schema.determineOperationTypeName(operation.type),
      ),
      selection: selection,
      variables: variables,
      usedFragments: usedFragments,
    );
  }

  final reuseCount = _countReuseSelections(
    operations.values.map((operation) => operation.selection),
  );
  final fragmentReuseCount = _countReuseSelections(
    fragments.values.map((fragment) => fragment.selection),
  );
  log.emit(
    LogEvent(
      level: LogLevel.debug,
      category: LogCategory.ir,
      message:
          "Built IR (${operations.length} operations, ${fragments.length} fragments, ${reuseCount + fragmentReuseCount} reusable selections).",
    ),
  );

  return DocumentIR(
    operations: operations,
    fragments: fragments,
  );
}

SelectionSetIR _buildSelectionSetIr({
  required SchemaIndex schema,
  required ResolvedSelectionSet selectionSet,
  required bool reuseFragments,
  FragmentName? reuseFragment,
}) {
  final fields = <ResponseKey, FieldIR>{};
  for (final entry in selectionSet.fields.entries) {
    final selection = entry.value;
    final typeNode = selection.effectiveTypeNode;
    final namedTypeName = unwrapNamedTypeName(typeNode) ?? "Object";
    final namedType = NamedTypeInfo(
      name: TypeName(namedTypeName),
      kind: typeKindFor(schema, TypeName(namedTypeName)),
    );
    fields[ResponseKey(entry.key)] = FieldIR(
      responseKey: ResponseKey(selection.responseKey),
      fieldName: FieldName(selection.fieldName),
      typeNode: typeNode,
      namedType: namedType,
      selectionSet: selection.selectionSet == null
          ? null
          : _buildSelectionSetIr(
              schema: schema,
              selectionSet: selection.selectionSet!,
              reuseFragments: reuseFragments,
              reuseFragment:
                  reuseFragments && selection.fragmentSpreadOnlyName != null
                      ? FragmentName(selection.fragmentSpreadOnlyName!)
                      : null,
            ),
      isSynthetic: selection.isSynthetic,
    );
  }

  final inlineFragments = <TypeName, SelectionSetIR>{};
  for (final entry in selectionSet.inlineFragments.entries) {
    inlineFragments[TypeName(entry.key)] = _buildSelectionSetIr(
      schema: schema,
      selectionSet: entry.value,
      reuseFragments: reuseFragments,
    );
  }

  return SelectionSetIR(
    parentTypeName: TypeName(selectionSet.parentTypeName),
    fields: fields,
    inlineFragments: inlineFragments,
    fragmentSpreads: {
      for (final name in selectionSet.fragmentSpreads) FragmentName(name),
    },
    unconditionalFragmentSpreads: {
      for (final name in selectionSet.unconditionalFragmentSpreads)
        FragmentName(name),
    },
    reuseFragment: reuseFragment,
  );
}

Set<FragmentName> _collectUsedFragments(
  SelectionSetIR selection, {
  required Map<FragmentName, FragmentIR> fragments,
}) {
  final result = <FragmentName>{};

  void visitSelection(SelectionSetIR current) {
    for (final name in current.fragmentSpreads) {
      if (!result.add(name)) continue;
      final fragment = fragments[name];
      if (fragment != null) {
        visitSelection(fragment.selection);
      }
    }
    for (final field in current.fields.values) {
      final nested = field.selectionSet;
      if (nested != null) {
        visitSelection(nested);
      }
    }
    for (final inline in current.inlineFragments.values) {
      visitSelection(inline);
    }
  }

  visitSelection(selection);
  return result;
}

int _countReuseSelections(Iterable<SelectionSetIR> roots) {
  var count = 0;

  void visit(SelectionSetIR selection) {
    if (selection.reuseFragment != null) {
      count += 1;
    }
    for (final field in selection.fields.values) {
      final nested = field.selectionSet;
      if (nested != null) {
        visit(nested);
      }
    }
    for (final inline in selection.inlineFragments.values) {
      visit(inline);
    }
  }

  for (final root in roots) {
    visit(root);
  }
  return count;
}

VariableIR _variableFromDefinition({
  required SchemaIndex schema,
  required String name,
  required TypeNode typeNode,
  bool hasDefaultValue = false,
}) {
  final namedTypeName = unwrapNamedTypeName(typeNode) ?? "Object";
  final namedType = NamedTypeInfo(
    name: TypeName(namedTypeName),
    kind: typeKindFor(schema, TypeName(namedTypeName)),
  );
  return VariableIR(
    name: VariableName(name),
    typeNode: typeNode,
    namedType: namedType,
    hasDefaultValue: hasDefaultValue,
  );
}

List<VariableIR> _fragmentVariableList({
  required SchemaIndex schema,
  required DocumentIndex documentIndex,
  required Map<String, DirectiveDefinitionNode> directives,
  required FragmentDefinitionNode fragment,
}) {
  final varTypes = _fragmentVarTypes(
    schema: schema,
    documentIndex: documentIndex,
    directives: directives,
    fragment: fragment,
  );
  return varTypes.entries
      .map(
        (entry) => _variableFromDefinition(
          schema: schema,
          name: entry.key,
          typeNode: entry.value,
        ),
      )
      .toList(growable: false);
}

Map<String, TypeNode> _fragmentVarTypes({
  required SchemaIndex schema,
  required DocumentIndex documentIndex,
  required Map<String, DirectiveDefinitionNode> directives,
  required FragmentDefinitionNode fragment,
}) {
  return _collectVarTypes(
    schema: schema,
    documentIndex: documentIndex,
    directives: directives,
    selectionSet: fragment.selectionSet,
    parentTypeName: fragment.typeCondition.on.name.value,
    fragmentStack: {fragment.name.value},
  );
}

Map<String, TypeNode> _collectVarTypes({
  required SchemaIndex schema,
  required DocumentIndex documentIndex,
  required Map<String, DirectiveDefinitionNode> directives,
  required SelectionSetNode selectionSet,
  required String parentTypeName,
  required Set<String> fragmentStack,
}) {
  final parentType = schema.lookupType(NameNode(value: parentTypeName));
  if (parentType == null) return {};

  final result = <String, TypeNode>{};

  for (final selection in selectionSet.selections) {
    final selectionDirectives = switch (selection) {
      FieldNode(:final directives) => directives,
      InlineFragmentNode(:final directives) => directives,
      FragmentSpreadNode(:final directives) => directives,
      _ => const <DirectiveNode>[],
    };
    for (final directive in selectionDirectives) {
      _mergeVarTypes(
        result,
        _collectVarTypesFromArguments(
          schema,
          directive.arguments,
          directives[directive.name.value]?.args ?? const [],
        ),
      );
    }

    if (selection is FieldNode) {
      final fieldDef =
          schema.lookupFieldDefinitionNode(parentType, selection.name);
      if (fieldDef != null) {
        _mergeVarTypes(
          result,
          _collectVarTypesFromArguments(
            schema,
            selection.arguments,
            fieldDef.args,
          ),
        );

        if (selection.selectionSet != null) {
          final fieldType =
              schema.lookupTypeDefinitionFromTypeNode(fieldDef.type);
          if (fieldType != null) {
            _mergeVarTypes(
              result,
              _collectVarTypes(
                schema: schema,
                documentIndex: documentIndex,
                directives: directives,
                selectionSet: selection.selectionSet!,
                parentTypeName: fieldType.name.value,
                fragmentStack: fragmentStack,
              ),
            );
          }
        }
      }
    } else if (selection is InlineFragmentNode) {
      final typeName = selection.typeCondition?.on.name.value ?? parentTypeName;
      _mergeVarTypes(
        result,
        _collectVarTypes(
          schema: schema,
          documentIndex: documentIndex,
          directives: directives,
          selectionSet: selection.selectionSet,
          parentTypeName: typeName,
          fragmentStack: fragmentStack,
        ),
      );
    } else if (selection is FragmentSpreadNode) {
      final name = selection.name.value;
      if (fragmentStack.contains(name)) {
        throw StateError("Fragment spread cycle detected at $name");
      }
      final fragment = documentIndex.getFragment(name);
      _mergeVarTypes(
        result,
        _collectVarTypes(
          schema: schema,
          documentIndex: documentIndex,
          directives: directives,
          selectionSet: fragment.selectionSet,
          parentTypeName: fragment.typeCondition.on.name.value,
          fragmentStack: {...fragmentStack, name},
        ),
      );
    }
  }

  return result;
}

Map<String, TypeNode> _collectVarTypesFromArguments(
  SchemaIndex schema,
  List<ArgumentNode> arguments,
  List<InputValueDefinitionNode> definitions,
) {
  final types = {
    for (final definition in definitions)
      definition.name.value: definition.type,
  };
  final result = <String, TypeNode>{};
  for (final argument in arguments) {
    final type = types[argument.name.value];
    if (type == null) continue;
    _mergeVarTypes(
      result,
      _collectVarTypesFromValue(schema, argument.value, type),
    );
  }
  return result;
}

Map<String, TypeNode> _collectVarTypesFromValue(
  SchemaIndex schema,
  ValueNode value,
  TypeNode typeNode,
) {
  if (value is VariableNode) {
    return {value.name.value: typeNode};
  }
  if (value is ListValueNode && typeNode is ListTypeNode) {
    final result = <String, TypeNode>{};
    for (final entry in value.values) {
      _mergeVarTypes(
        result,
        _collectVarTypesFromValue(schema, entry, typeNode.type),
      );
    }
    return result;
  }
  if (value is ObjectValueNode) {
    if (typeNode is! NamedTypeNode) return {};
    final typeName = typeNode.name.value;
    final typeDef = schema.lookupType(NameNode(value: typeName));
    if (typeDef is InputObjectTypeDefinitionNode) {
      final result = <String, TypeNode>{};
      final inputFields = schema.lookupInputValueDefinitions(typeDef);
      for (final field in value.fields) {
        final inputField =
            inputFields.whereType<InputValueDefinitionNode?>().firstWhere(
                  (entry) => entry?.name.value == field.name.value,
                  orElse: () => null,
                );
        if (inputField != null) {
          _mergeVarTypes(
            result,
            _collectVarTypesFromValue(schema, field.value, inputField.type),
          );
        }
      }
      return result;
    }
    return {};
  }
  return {};
}

void _mergeVarTypes(
  Map<String, TypeNode> target,
  Map<String, TypeNode> other,
) {
  for (final MapEntry(key: name, value: type) in other.entries) {
    // The variable has to fit everywhere, so non-null wins.
    if (target[name]?.isNonNull ?? false) continue;
    target[name] = type;
  }
}
