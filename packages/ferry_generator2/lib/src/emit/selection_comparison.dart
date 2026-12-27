import "package:gql/ast.dart";

import "../ir/model.dart";
import "../ir/names.dart";
import "data_emitter_context.dart";
import "fragment_interface_refs.dart";

/// Whether [a] and [b] can be represented by the same generated class.
bool isSameSelection(SelectionSetIR a, SelectionSetIR b) {
  if (identical(a, b)) return true;
  return a.reuseFragment == b.reuseFragment &&
      _isSameSet(
        a.unconditionalFragmentSpreads,
        b.unconditionalFragmentSpreads,
      ) &&
      a.fields.length == b.fields.length &&
      a.fields.entries.every((entry) {
        final other = b.fields[entry.key];
        return other != null && _isSameField(entry.value, other);
      }) &&
      a.inlineFragments.length == b.inlineFragments.length &&
      a.inlineFragments.entries.every((entry) {
        final other = b.inlineFragments[entry.key];
        return other != null && isSameSelection(entry.value, other);
      });
}

bool _isSameSet(Set<FragmentName> a, Set<FragmentName> b) =>
    a.length == b.length && a.containsAll(b);

bool _isSameField(FieldIR a, FieldIR b) {
  final selectionA = a.selectionSet;
  final selectionB = b.selectionSet;
  if (selectionA == null || selectionB == null) {
    return selectionA == selectionB && a.typeNode == b.typeNode;
  }
  return a.typeNode == b.typeNode && isSameSelection(selectionA, selectionB);
}

/// Whether a class with [fields] can implement the fragment interface
/// [interfaceKey].
///
/// It cannot if a field the fragment selects unconditionally can be missing,
/// for example because another selection includes its parent more often.
bool canImplementInterface({
  required DataEmitterContext ctx,
  required Map<ResponseKey, FieldIR> fields,
  required String interfaceKey,
}) {
  for (final key in ctx.interfaceWithParents(interfaceKey)) {
    final selection = ctx.fragmentInterfaceSelections[key];
    if (selection == null) continue;
    for (final expected in selection.fields.values) {
      final actual = fields[expected.responseKey];
      if (actual == null ||
          !_isAssignable(actual.typeNode, expected.typeNode)) {
        return false;
      }
      final expectedNested = expected.selectionSet;
      if (expectedNested == null) continue;
      final actualNested = actual.selectionSet;
      if (actualNested == null) return false;

      final reused = expectedNested.reuseFragment;
      if (reused != null &&
          actualNested.reuseFragment != reused &&
          !expandFragmentSpreads(
            ctx: ctx,
            fragmentSpreads: actualNested.unconditionalFragmentSpreads,
          ).contains(reused)) {
        return false;
      }
      final canImplementNested = canImplementInterface(
        ctx: ctx,
        fields: actualNested.fields,
        interfaceKey:
            reused?.value ?? nestedInterfaceKey(key, expected.responseKey),
      );
      if (!canImplementNested) return false;
    }
  }
  return true;
}

/// Compares nullability only: both nodes describe the same schema field.
bool _isAssignable(TypeNode actual, TypeNode expected) {
  if (expected.isNonNull && !actual.isNonNull) return false;
  if (actual is ListTypeNode && expected is ListTypeNode) {
    return _isAssignable(actual.type, expected.type);
  }
  return true;
}
