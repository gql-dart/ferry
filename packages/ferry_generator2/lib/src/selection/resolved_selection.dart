import "package:gql/ast.dart";

import "../schema/type_utils.dart";

/// A field of a [ResolvedSelectionSet] with all its selections merged.
final class FieldSelection {
  final String responseKey;
  final String fieldName;
  final String argumentsKey;

  /// The type from the schema. See [effectiveTypeNode] for the type of the
  /// field in a response.
  final TypeNode typeNode;
  final ResolvedSelectionSet? selectionSet;

  /// The fragment this field spreads if it selects nothing else.
  final String? fragmentSpreadOnlyName;
  final bool isSynthetic;

  /// Identifies the `@include`/`@skip` directives the field depends on, or null
  /// if it is always present.
  final String? condition;

  const FieldSelection({
    required this.responseKey,
    required this.fieldName,
    required this.argumentsKey,
    required this.typeNode,
    required this.selectionSet,
    required this.fragmentSpreadOnlyName,
    required this.isSynthetic,
    this.condition,
  });

  /// [typeNode], but nullable if the field can be missing in the response.
  TypeNode get effectiveTypeNode =>
      condition == null ? typeNode : makeTypeNodeNullable(typeNode);

  FieldSelection withCondition(String condition) => FieldSelection(
        responseKey: responseKey,
        fieldName: fieldName,
        argumentsKey: argumentsKey,
        typeNode: typeNode,
        selectionSet: selectionSet,
        fragmentSpreadOnlyName: fragmentSpreadOnlyName,
        isSynthetic: isSynthetic,
        condition: condition,
      );

  /// Replaces the nested selections. They no longer match those of
  /// [fragmentSpreadOnlyName].
  FieldSelection withSelectionSet(ResolvedSelectionSet selectionSet) =>
      _withNested(selectionSet, null);

  /// Replaces the nested selections with equivalent ones.
  FieldSelection copyWithNested(ResolvedSelectionSet selectionSet) =>
      _withNested(selectionSet, fragmentSpreadOnlyName);

  FieldSelection _withNested(
    ResolvedSelectionSet selectionSet,
    String? fragmentSpreadOnlyName,
  ) =>
      FieldSelection(
        responseKey: responseKey,
        fieldName: fieldName,
        argumentsKey: argumentsKey,
        typeNode: typeNode,
        selectionSet: selectionSet,
        fragmentSpreadOnlyName: fragmentSpreadOnlyName,
        isSynthetic: isSynthetic,
        condition: condition,
      );
}

/// Everything a selection set selects, with fragments resolved.
final class ResolvedSelectionSet {
  final String parentTypeName;
  final Map<String, FieldSelection> fields;

  /// Selections that depend on the concrete type, keyed by type condition.
  final Map<String, ResolvedSelectionSet> inlineFragments;
  final Set<String> fragmentSpreads;
  final Set<String> unconditionalFragmentSpreads;

  const ResolvedSelectionSet({
    required this.parentTypeName,
    required this.fields,
    required this.inlineFragments,
    required this.fragmentSpreads,
    required this.unconditionalFragmentSpreads,
  });

  const ResolvedSelectionSet.empty(this.parentTypeName)
      : fields = const {},
        inlineFragments = const {},
        fragmentSpreads = const {},
        unconditionalFragmentSpreads = const {};

  ResolvedSelectionSet copyWith({
    String? parentTypeName,
    Map<String, FieldSelection>? fields,
    Map<String, ResolvedSelectionSet>? inlineFragments,
    Set<String>? fragmentSpreads,
    Set<String>? unconditionalFragmentSpreads,
  }) =>
      ResolvedSelectionSet(
        parentTypeName: parentTypeName ?? this.parentTypeName,
        fields: fields ?? this.fields,
        inlineFragments: inlineFragments ?? this.inlineFragments,
        fragmentSpreads: fragmentSpreads ?? this.fragmentSpreads,
        unconditionalFragmentSpreads:
            unconditionalFragmentSpreads ?? this.unconditionalFragmentSpreads,
      );
}
