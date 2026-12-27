import "package:code_builder/code_builder.dart";
import "package:gql/ast.dart";

import "../config/builder_config.dart";
import "collection_helpers.dart";
import "data_emitter_context.dart";
import "data_emitter_types.dart";
import "fragment_interface_refs.dart";
import "selection_comparison.dart";
import "../ir/model.dart";
import "../ir/names.dart";
import "../ir/types.dart";
import "../utils/naming.dart";
import "emitter_helpers.dart";

/// Describes the fields of the class for [selectionSet].
///
/// [parents] are the supertypes of the class. If they declare a field, its type
/// has to be a subtype of theirs. [interfaceKeys] are the fragment interfaces
/// the class implements. [canReuseFragment] tells whether a field that only
/// spreads a fragment can use the class of that fragment.
List<FieldSpec> buildFieldSpecs({
  required DataEmitterContext ctx,
  required String baseName,
  required SelectionSetIR selectionSet,
  Iterable<DataClassShape> parents = const [],
  Iterable<String> interfaceKeys = const [],
  bool Function(FieldIR field)? canReuseFragment,
}) {
  final fields = <FieldSpec>[];
  for (final selection in selectionSet.fields.values) {
    final fieldName = selection.responseKey.value;
    final propertyName = identifier(fieldName);
    final nestedBaseName = "${baseName}_$fieldName";
    final namedTypeName = selection.namedType.name.value;
    final namedTypeKind = selection.namedType.kind;

    var needsClass = false;
    var refines = const <String>[];
    Reference? namedTypeRef;

    if (selection.selectionSet case final nested?) {
      final inherited = {
        for (final parent in parents)
          if (parent.fields[selection.responseKey] case final field?)
            field.namedTypeRef.symbol!: field,
      };
      final reuseFragment = nested.reuseFragment;
      if (inherited.length == 1 &&
          _canUseInheritedType(
            ctx,
            nested,
            inherited.values.single,
            interfaceKeys: nestedInterfaceKeys(
              ctx: ctx,
              parentInterfaces: interfaceKeys,
              field: selection.responseKey,
            ),
          )) {
        namedTypeRef = inherited.values.single.namedTypeRef;
      } else if (reuseFragment != null &&
          (canReuseFragment == null || canReuseFragment(selection))) {
        namedTypeRef =
            fragmentDataReference(ctx: ctx, fragmentName: reuseFragment);
      } else {
        needsClass = true;
        refines = inherited.keys.toList();
        namedTypeRef = Reference(builtClassName(nestedBaseName), "#data");
      }
    } else if (namedTypeKind == GraphQLTypeKind.enumType ||
        namedTypeKind == GraphQLTypeKind.inputObject) {
      namedTypeRef = Reference(
        builtClassName(namedTypeName),
        "#schema",
      );
    } else if (namedTypeKind == GraphQLTypeKind.scalar) {
      namedTypeRef = scalarReference(ctx: ctx, typeName: namedTypeName);
    } else {
      namedTypeRef = refer("Object");
    }

    final typeRef = typeReferenceForTypeNode(
      selection.typeNode,
      namedTypeRef,
    );
    final description = ctx.fieldDescription(
      parentTypeName: selectionSet.parentTypeName,
      fieldName: selection.fieldName,
      isSynthetic: selection.isSynthetic,
    );

    fields.add(
      FieldSpec(
        responseKey: fieldName,
        propertyName: propertyName,
        typeNode: selection.typeNode,
        namedType: selection.namedType,
        typeRef: typeRef,
        namedTypeRef: namedTypeRef,
        selectionSet: selection.selectionSet,
        description: description,
        needsClass: needsClass,
        refines: refines,
      ),
    );
  }
  return fields;
}

bool _canUseInheritedType(
  DataEmitterContext ctx,
  SelectionSetIR selection,
  FieldSpec inherited, {
  required Iterable<String> interfaceKeys,
}) {
  if (!isSameSelection(selection, inherited.selectionSet!)) return false;
  final node = ctx.dataClassNodes[inherited.namedTypeRef.symbol];
  // The classes of reused fragments implement everything the selection needs.
  return node == null || node.base.interfaceKeys.containsAll(interfaceKeys);
}

Reference fragmentDataReference({
  required DataEmitterContext ctx,
  required FragmentName fragmentName,
}) {
  final url = ctx.fragmentSourceUrls[fragmentName];
  if (url == null) {
    return Reference(builtClassName("${fragmentName.value}Data"), "#data");
  }
  return Reference(builtClassName("${fragmentName.value}Data"), "$url#data");
}

Reference fragmentInterfaceReference({
  required DataEmitterContext ctx,
  required FragmentName fragmentName,
}) {
  final url = ctx.fragmentSourceUrls[fragmentName];
  if (url == null) {
    return Reference(builtClassName(fragmentName.value), "#data");
  }
  return Reference(builtClassName(fragmentName.value), "$url#data");
}

Reference scalarReference({
  required DataEmitterContext ctx,
  required String typeName,
}) {
  final override = ctx.config.typeOverrides[typeName];
  if (override?.type != null) {
    if (override!.import != null) {
      ctx.extraImports.add(override.import!);
    }
    return Reference(override.type);
  }

  return switch (typeName) {
    "Int" => refer("int"),
    "Float" => refer("double"),
    "Boolean" => refer("bool"),
    "ID" => refer("String"),
    "String" => refer("String"),
    _ => refer("Object"),
  };
}

bool isMapOverride({
  required DataEmitterContext ctx,
  required String typeName,
}) {
  return isMapOverrideType(typeName, ctx.config.typeOverrides);
}

Reference typeReferenceForTypeNode(
  TypeNode typeNode,
  Reference namedTypeRef,
) {
  if (typeNode is ListTypeNode) {
    return TypeReference(
      (b) => b
        ..symbol = "List"
        ..isNullable = !typeNode.isNonNull
        ..types.add(typeReferenceForTypeNode(typeNode.type, namedTypeRef)),
    );
  }
  if (typeNode is NamedTypeNode) {
    if (namedTypeRef is TypeReference) {
      return namedTypeRef.rebuild((b) => b..isNullable = !typeNode.isNonNull);
    }
    return TypeReference(
      (b) => b
        ..symbol = namedTypeRef.symbol
        ..url = namedTypeRef.url
        ..isNullable = !typeNode.isNonNull,
    );
  }
  throw StateError("Invalid type node");
}

bool canUseListFrom({
  required DataEmitterContext ctx,
  required String typeName,
  required NamedTypeInfo namedType,
  required TypeOverrideConfig? override,
}) {
  if (namedType.kind != GraphQLTypeKind.scalar) return false;
  if (override?.fromJsonFunctionName != null) return false;
  if (canUseListFromForBuiltinScalar(typeName)) return true;
  if (isBuiltinScalarName(typeName)) return false;
  final overrideType = override?.type;
  if (overrideType == null) return false;
  final normalized = overrideType.replaceAll(" ", "");
  if (normalized == "Object" ||
      normalized == "Object?" ||
      normalized == "dynamic") {
    return false;
  }
  return true;
}

Reference typeReferenceWithNullability(
  Reference typeRef, {
  required bool isNullable,
}) {
  if (typeRef is TypeReference) {
    return typeRef.rebuild((b) => b..isNullable = isNullable);
  }
  return TypeReference(
    (b) => b
      ..symbol = typeRef.symbol
      ..url = typeRef.url
      ..isNullable = isNullable,
  );
}

bool isNullableField(FieldSpec field) {
  final typeRef = field.typeRef;
  if (typeRef is TypeReference) {
    return typeRef.isNullable ?? false;
  }
  return false;
}
