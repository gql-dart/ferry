import "package:gql/ast.dart";

import "../schema/schema.dart";
import "resolved_selection.dart";

/// Merges resolved selection sets and brings them into a normal form.
///
/// In a normalized [ResolvedSelectionSet]:
///
/// - Type conditions are flat: no entry of `inlineFragments` has inline
///   fragments of its own.
/// - Every type condition also contains the selections of all other conditions
///   that always apply together with it.
/// - For every concrete type, one condition contains everything that is
///   selected for that type. If no written condition does, there is an
///   additional condition for the concrete type.
/// - A field that is selected both unconditionally and under a type condition
///   has its full, merged selection under the type condition.
class SelectionMerger {
  final SchemaIndex schema;

  const SelectionMerger(this.schema);

  Set<String> possibleTypes(String typeName) =>
      schema.possibleTypesOf(typeName);

  /// Whether a condition on [typeCondition] is always met within [parentType].
  bool alwaysApplies({
    required String parentType,
    required String typeCondition,
  }) {
    if (parentType == typeCondition) return true;
    final parentPossible = possibleTypes(parentType);
    return parentPossible.isNotEmpty &&
        possibleTypes(typeCondition).containsAll(parentPossible);
  }

  /// Merges [incoming] into [existing], which have the same response key.
  FieldSelection mergeFields(
    FieldSelection existing,
    FieldSelection incoming,
    String parentTypeName,
  ) {
    if (identical(existing, incoming)) return existing;
    _assertCompatible(existing, incoming, parentTypeName);

    final condition = switch ((existing.condition, incoming.condition)) {
      (null, _) || (_, null) => null,
      (final a?, final b?) => a == b ? a : _anyOf(a, b),
    };
    final typeNode = _mergeTypeNodes(
      existing.typeNode,
      incoming.typeNode,
      () => _conflict(existing, parentTypeName, "different types"),
    );

    final sharedFragment =
        existing.fragmentSpreadOnlyName == incoming.fragmentSpreadOnlyName
            ? existing.fragmentSpreadOnlyName
            : null;
    final ResolvedSelectionSet? selectionSet;
    if (existing.selectionSet == null || incoming.selectionSet == null) {
      selectionSet = existing.selectionSet ?? incoming.selectionSet;
    } else if (sharedFragment != null) {
      // Both sides select exactly the same fragment, so it is complete
      // whenever the field is present.
      selectionSet = existing.condition == null
          ? existing.selectionSet
          : incoming.selectionSet;
    } else {
      // The merged field can be present while only one side was included. The
      // selections of the other side are missing then.
      selectionSet = mergeSelectionSets(
        _whenIncluded(existing, otherCondition: incoming.condition),
        _whenIncluded(incoming, otherCondition: existing.condition),
      );
    }

    return FieldSelection(
      responseKey: existing.responseKey,
      fieldName: existing.fieldName,
      argumentsKey: existing.argumentsKey,
      typeNode: typeNode,
      selectionSet: selectionSet,
      fragmentSpreadOnlyName: sharedFragment,
      isSynthetic: existing.isSynthetic && incoming.isSynthetic,
      condition: condition,
    );
  }

  ResolvedSelectionSet _whenIncluded(
    FieldSelection field, {
    required String? otherCondition,
  }) {
    final condition = field.condition;
    final selectionSet = field.selectionSet!;
    if (condition == null || condition == otherCondition) return selectionSet;
    return makeConditional(selectionSet, condition);
  }

  /// Merges two selection sets that apply to the same object.
  ResolvedSelectionSet mergeSelectionSets(
    ResolvedSelectionSet a,
    ResolvedSelectionSet b,
  ) {
    if (identical(a, b)) return a;
    final parentTypeName = _moreSpecific(a.parentTypeName, b.parentTypeName);
    return (SelectionSetBuilder(this, parentTypeName)
          ..add(a)
          ..add(b))
        .build();
  }

  /// Marks everything in [selectionSet] as present only under [condition].
  ResolvedSelectionSet makeConditional(
    ResolvedSelectionSet selectionSet,
    String condition,
  ) {
    final cleared = _clearUnconditionalFragmentSpreads(selectionSet);
    return ResolvedSelectionSet(
      parentTypeName: cleared.parentTypeName,
      fields: {
        for (final MapEntry(:key, value: field) in cleared.fields.entries)
          key: field.withCondition(
            field.condition == null
                ? condition
                : _allOf(field.condition!, condition),
          ),
      },
      inlineFragments: {
        for (final MapEntry(:key, :value) in cleared.inlineFragments.entries)
          key: makeConditional(value, condition),
      },
      fragmentSpreads: cleared.fragmentSpreads,
      unconditionalFragmentSpreads: const {},
    );
  }

  /// Marks fields of [base] as conditional if they can be missing in
  /// [refined], which is the selection for a subtype of the same object.
  ///
  /// `friend @include(if: $a) { name } ... on Human { friend { id } }` selects
  /// `friend` for every human, but its `name` only if `$a` is true. Code that
  /// only knows the base selection must not rely on `name` either.
  ResolvedSelectionSet weakenToMatch(
    ResolvedSelectionSet base,
    ResolvedSelectionSet refined,
  ) {
    if (identical(base, refined)) return base;
    final refinedTypes = possibleTypes(refined.parentTypeName);

    FieldSelection weakenField(
      FieldSelection field,
      Iterable<FieldSelection?> counterparts,
    ) {
      var result = field;
      for (final counterpart in counterparts.nonNulls.toSet()) {
        if (identical(result, counterpart)) continue;
        if (result.condition == null && counterpart.condition != null) {
          result = result.withCondition(counterpart.condition!);
        }
        final nested = result.selectionSet;
        final refinedNested = counterpart.selectionSet;
        if (nested != null && refinedNested != null) {
          final weakened = weakenToMatch(nested, refinedNested);
          if (!identical(weakened, nested)) {
            result = result.withSelectionSet(weakened);
          }
        }
      }
      return result;
    }

    final refinedConditions = {
      for (final type in refinedTypes)
        type: refined.inlineFragments[conditionFor(refined, type)],
    };
    FieldSelection? refinedField(String type, String key) =>
        refinedConditions[type]?.fields[key] ?? refined.fields[key];

    var changed = false;
    Map<String, FieldSelection> weakenFields(
      Map<String, FieldSelection> fields,
      Iterable<FieldSelection?> Function(String key) counterparts,
    ) =>
        fields.map((key, field) {
          final weakened = weakenField(field, counterparts(key));
          changed = changed || !identical(weakened, field);
          return MapEntry(key, weakened);
        });

    final fields = weakenFields(
      base.fields,
      (key) => [
        refined.fields[key],
        for (final type in refinedTypes) refinedField(type, key),
      ],
    );
    final inlineFragments = base.inlineFragments.map((typeName, selection) {
      final types = possibleTypes(typeName).intersection(refinedTypes);
      return MapEntry(
        typeName,
        selection.copyWith(
          fields: weakenFields(
            selection.fields,
            (key) => [for (final type in types) refinedField(type, key)],
          ),
        ),
      );
    });
    if (!changed) return base;
    return base.copyWith(fields: fields, inlineFragments: inlineFragments);
  }

  /// The type condition of [selectionSet] that holds everything selected for
  /// the concrete type [typeName], or null if only the base selection applies.
  String? conditionFor(ResolvedSelectionSet selectionSet, String typeName) =>
      schema.dispatchCondition(
        parentType: selectionSet.parentTypeName,
        conditions: selectionSet.inlineFragments.keys,
        concreteType: typeName,
      );

  String _moreSpecific(String a, String b) {
    if (a == b) return a;
    final typesA = possibleTypes(a);
    final typesB = possibleTypes(b);
    if (typesA.length > typesB.length && typesA.containsAll(typesB)) return b;
    return a;
  }

  TypeNode _mergeTypeNodes(
    TypeNode a,
    TypeNode b,
    StateError Function() conflict,
  ) {
    final isNonNull = a.isNonNull || b.isNonNull;
    if (a is ListTypeNode && b is ListTypeNode) {
      return ListTypeNode(
        type: _mergeTypeNodes(a.type, b.type, conflict),
        isNonNull: isNonNull,
      );
    }
    if (a is NamedTypeNode && b is NamedTypeNode) {
      final nameA = a.name.value;
      final nameB = b.name.value;
      if (nameA != nameB &&
          (possibleTypes(nameA).isEmpty || possibleTypes(nameB).isEmpty)) {
        throw conflict();
      }
      return NamedTypeNode(
        name: NameNode(value: _moreSpecific(nameA, nameB)),
        isNonNull: isNonNull,
      );
    }
    throw conflict();
  }

  void _assertCompatible(
    FieldSelection existing,
    FieldSelection incoming,
    String parentTypeName,
  ) {
    if (existing.fieldName != incoming.fieldName) {
      throw StateError(
        "Conflicting fields for response key ${existing.responseKey} on $parentTypeName: ${existing.fieldName} vs ${incoming.fieldName}",
      );
    }
    if (existing.argumentsKey != incoming.argumentsKey) {
      throw StateError(
        "Conflicting arguments for response key ${existing.responseKey} on $parentTypeName",
      );
    }
  }

  StateError _conflict(
    FieldSelection field,
    String parentTypeName,
    String reason,
  ) =>
      StateError(
        "Conflicting fields for response key ${field.responseKey} on $parentTypeName: $reason",
      );
}

/// Collects the selections of one selection set and normalizes them.
class SelectionSetBuilder {
  final SelectionMerger _merger;
  final String parentTypeName;
  final Set<String> _parentTypes;

  final Map<String, FieldSelection> _fields = {};
  final Map<String, ResolvedSelectionSet> _conditions = {};
  final Set<String> _fragmentSpreads = {};
  final Set<String> _unconditionalFragmentSpreads = {};

  SelectionSetBuilder(this._merger, this.parentTypeName)
      : _parentTypes = _merger.possibleTypes(parentTypeName);

  void addField(FieldSelection field) {
    final existing = _fields[field.responseKey];
    _fields[field.responseKey] = existing == null
        ? field
        : _merger.mergeFields(existing, field, parentTypeName);
  }

  /// Adds selections that apply to every object of the parent type.
  void add(ResolvedSelectionSet selectionSet) {
    selectionSet.fields.values.forEach(addField);
    _fragmentSpreads.addAll(selectionSet.fragmentSpreads);
    _unconditionalFragmentSpreads
        .addAll(selectionSet.unconditionalFragmentSpreads);
    selectionSet.inlineFragments.forEach(addWithTypeCondition);
  }

  /// Adds selections that only apply to objects of type [typeCondition].
  void addWithTypeCondition(
    String typeCondition,
    ResolvedSelectionSet selectionSet,
  ) {
    _addCondition(typeCondition, selectionSet);
  }

  void _addCondition(
    String typeCondition,
    ResolvedSelectionSet selectionSet, {
    ({String typeCondition, Set<String> types})? enclosing,
  }) {
    final within = enclosing?.types;
    final own = selectionSet.copyWith(inlineFragments: const {});
    final conditionTypes = _typesFor(typeCondition);
    final applicable =
        within == null ? conditionTypes : conditionTypes.intersection(within);

    if ((within == null && typeCondition == parentTypeName) ||
        (_parentTypes.isNotEmpty && applicable.containsAll(_parentTypes))) {
      add(own);
    } else if (applicable.isEmpty) {
      // Never applies here, but the document still spreads the fragments.
      _fragmentSpreads.addAll(_allFragmentSpreads(selectionSet));
      return;
    } else if (applicable.length == conditionTypes.length) {
      _mergeCondition(typeCondition, own);
    } else if (enclosing != null && applicable.length == within!.length) {
      // Always applies within the enclosing condition.
      _mergeCondition(enclosing.typeCondition, own);
    } else {
      for (final typeName in applicable) {
        _mergeCondition(typeName, own);
      }
    }

    for (final MapEntry(key: nestedCondition, value: nested)
        in selectionSet.inlineFragments.entries) {
      _addCondition(
        nestedCondition,
        nested,
        enclosing: (typeCondition: typeCondition, types: applicable),
      );
    }
  }

  void _mergeCondition(String typeCondition, ResolvedSelectionSet selection) {
    final existing = _conditions[typeCondition];
    _conditions[typeCondition] = existing == null
        ? selection.copyWith(parentTypeName: typeCondition)
        : _mergeFlat(existing, selection);
  }

  /// Merges selection sets without inline fragments.
  ResolvedSelectionSet _mergeFlat(
    ResolvedSelectionSet target,
    ResolvedSelectionSet other,
  ) {
    final fields = Map.of(target.fields);
    for (final field in other.fields.values) {
      final existing = fields[field.responseKey];
      fields[field.responseKey] = existing == null
          ? field
          : _merger.mergeFields(existing, field, target.parentTypeName);
    }
    return target.copyWith(
      fields: fields,
      fragmentSpreads: {...target.fragmentSpreads, ...other.fragmentSpreads},
      unconditionalFragmentSpreads: {
        ...target.unconditionalFragmentSpreads,
        ...other.unconditionalFragmentSpreads,
      },
    );
  }

  /// The possible types of [typeName] that can occur in this selection set.
  Set<String> _typesFor(String typeName) {
    final types = _merger.possibleTypes(typeName);
    return _parentTypes.isEmpty ? types : types.intersection(_parentTypes);
  }

  ResolvedSelectionSet build() {
    final written = Map.of(_conditions);
    final types = {for (final name in written.keys) name: _typesFor(name)};

    final conditions = <String, ResolvedSelectionSet>{};
    for (final MapEntry(key: name, value: selection) in written.entries) {
      var merged = selection;
      for (final MapEntry(key: other, value: otherSelection)
          in written.entries) {
        if (other != name && types[other]!.containsAll(types[name]!)) {
          merged = _mergeFlat(merged, otherSelection);
        }
      }
      conditions[name] = merged;
    }

    for (final typeName in types.values.expand((types) => types).toSet()) {
      if (written.containsKey(typeName)) continue;
      final matching =
          written.keys.where((name) => types[name]!.contains(typeName));
      final isCovered = matching.any(
        (name) => matching.every(
          (other) => types[other]!.containsAll(types[name]!),
        ),
      );
      if (isCovered) continue;
      conditions[typeName] = matching.fold(
        ResolvedSelectionSet.empty(typeName),
        (merged, name) => _mergeFlat(merged, written[name]!),
      );
    }

    final fields = Map.of(_fields);
    for (final MapEntry(key: name, value: selection)
        in conditions.entries.toList()) {
      final overlapping =
          selection.fields.keys.where(_fields.containsKey).toList();
      if (overlapping.isEmpty) continue;
      final refined = Map.of(selection.fields);
      for (final key in overlapping) {
        final field = refined[key] =
            _merger.mergeFields(refined[key]!, _fields[key]!, name);
        final baseField = fields[key]!;
        if (baseField.selectionSet != null && field.selectionSet != null) {
          final weakened = _merger.weakenToMatch(
            baseField.selectionSet!,
            field.selectionSet!,
          );
          if (!identical(weakened, baseField.selectionSet)) {
            fields[key] = baseField.withSelectionSet(weakened);
          }
        }
      }
      conditions[name] = selection.copyWith(fields: refined);
    }

    return ResolvedSelectionSet(
      parentTypeName: parentTypeName,
      fields: Map.unmodifiable(fields),
      inlineFragments: Map.unmodifiable(conditions),
      fragmentSpreads: Set.unmodifiable(_fragmentSpreads),
      unconditionalFragmentSpreads:
          Set.unmodifiable(_unconditionalFragmentSpreads),
    );
  }
}

Set<String> _allFragmentSpreads(ResolvedSelectionSet selectionSet) => {
      ...selectionSet.fragmentSpreads,
      for (final field in selectionSet.fields.values)
        if (field.selectionSet != null)
          ..._allFragmentSpreads(field.selectionSet!),
      for (final inline in selectionSet.inlineFragments.values)
        ..._allFragmentSpreads(inline),
    };

String _anyOf(String a, String b) =>
    ({...a.split(" | "), ...b.split(" | ")}.toList()..sort()).join(" | ");

String _allOf(String a, String b) => a == b ? a : "($a & $b)";

ResolvedSelectionSet _clearUnconditionalFragmentSpreads(
  ResolvedSelectionSet selectionSet,
) =>
    ResolvedSelectionSet(
      parentTypeName: selectionSet.parentTypeName,
      fields: selectionSet.fields.map(
        (key, field) => MapEntry(
          key,
          field.selectionSet == null
              ? field
              : field.copyWithNested(
                  _clearUnconditionalFragmentSpreads(field.selectionSet!),
                ),
        ),
      ),
      inlineFragments: selectionSet.inlineFragments.map(
        (key, inline) =>
            MapEntry(key, _clearUnconditionalFragmentSpreads(inline)),
      ),
      fragmentSpreads: selectionSet.fragmentSpreads,
      unconditionalFragmentSpreads: const {},
    );
