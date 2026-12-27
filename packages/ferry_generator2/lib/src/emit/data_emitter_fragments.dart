import "package:code_builder/code_builder.dart";
import "package:gql/ast.dart";

import "data_emitter_classes.dart";
import "data_emitter_context.dart";
import "data_emitter_fields.dart";
import "data_emitter_types.dart";
import "fragment_interface_refs.dart";
import "selection_comparison.dart";
import "../ir/model.dart";
import "../ir/names.dart";
import "../ir/types.dart";
import "../utils/naming.dart";
import "../utils/docs.dart";

void indexFragments({required DataEmitterContext ctx}) {
  for (final fragment in ctx.document.fragments.values) {
    final resolved = fragment.selection;
    ctx.fragmentInfo[fragment.name] = FragmentInfo(
      name: fragment.name,
      typeCondition: fragment.typeCondition,
      selectionSet: resolved,
      inlineTypes: resolved.inlineFragments.keys.toSet(),
    );
    _registerInterfaceSelection(
      ctx: ctx,
      fragmentName: fragment.name,
      interfaceKey: fragment.name.value,
      selectionSet: resolved,
      parents: const [],
    );
  }
  // The interfaces for type conditions implement those registered above.
  for (final fragment in ctx.document.fragments.values) {
    for (final entry in fragment.selection.inlineFragments.entries) {
      _registerInterfaceSelection(
        ctx: ctx,
        fragmentName: fragment.name,
        interfaceKey: inlineInterfaceKey(fragment.name, entry.key),
        selectionSet: _withoutInheritedClasses(
          entry.value,
          base: fragment.selection,
        ),
        parents: [fragment.name.value],
      );
    }
  }
}

/// Removes fields with nested selections if [base] already declares them with
/// the same type.
SelectionSetIR _withoutInheritedClasses(
  SelectionSetIR selection, {
  required SelectionSetIR base,
}) {
  bool isInherited(FieldIR field) {
    final inherited = base.fields[field.responseKey];
    final nested = field.selectionSet;
    return nested != null &&
        inherited != null &&
        field.typeNode == inherited.typeNode &&
        isSameSelection(nested, inherited.selectionSet!);
  }

  return selection.copyWith(
    fields: {
      for (final MapEntry(:key, value: field) in selection.fields.entries)
        if (!isInherited(field)) key: field,
    },
  );
}

({List<Spec> specs, DataEmitterContext ctx}) buildFragmentInterfaces({
  required DataEmitterContext ctx,
  required FragmentDefinitionNode fragment,
}) {
  final fragmentName = FragmentName(fragment.name.value);
  final info = ctx.fragmentInfo[fragmentName];
  if (info == null) return (specs: const <Spec>[], ctx: ctx);

  final specs = <Spec>[];
  final baseKey = fragmentName.value;
  specs.add(
    _buildFragmentInterfaceClass(
      ctx: ctx,
      interfaceKey: baseKey,
      selectionSet: info.selectionSet,
    ),
  );
  specs.addAll(
    _buildFragmentNestedInterfaces(
      ctx: ctx,
      interfaceKey: baseKey,
      selectionSet: info.selectionSet,
    ),
  );

  for (final entry in info.selectionSet.inlineFragments.entries) {
    final inlineKey = inlineInterfaceKey(fragmentName, entry.key);
    final selectionSet = ctx.fragmentInterfaceSelections[inlineKey]!;
    specs.add(
      _buildFragmentInterfaceClass(
        ctx: ctx,
        interfaceKey: inlineKey,
        selectionSet: selectionSet,
      ),
    );
    specs.addAll(
      _buildFragmentNestedInterfaces(
        ctx: ctx,
        interfaceKey: inlineKey,
        selectionSet: selectionSet,
      ),
    );
  }

  return (specs: specs, ctx: ctx);
}

({List<Spec> specs, DataEmitterContext ctx}) buildFragmentData({
  required DataEmitterContext ctx,
  required FragmentDefinitionNode fragment,
}) {
  final fragmentName = FragmentName(fragment.name.value);
  final resolved = ctx.fragmentInfo[fragmentName]?.selectionSet;
  if (resolved == null) return (specs: const <Spec>[], ctx: ctx);

  final baseName = "${fragmentName.value}Data";
  final specs = buildSelectionSetClasses(
    ctx: ctx,
    baseName: baseName,
    selectionSet: resolved,
    classImplements: [
      refer(builtClassName(fragmentName.value)),
    ],
    fragmentName: fragmentName.value,
  );

  return (specs: specs, ctx: ctx);
}

void _registerInterfaceSelection({
  required DataEmitterContext ctx,
  required FragmentName fragmentName,
  required String interfaceKey,
  required SelectionSetIR selectionSet,
  required List<String> parents,
}) {
  if (ctx.fragmentInterfaceSelections.containsKey(interfaceKey)) {
    return;
  }
  ctx.fragmentInterfaceSelections[interfaceKey] = selectionSet;
  ctx.interfaceKeyToFragmentName[interfaceKey] = fragmentName;
  ctx.interfaceParents[interfaceKey] = parents;

  for (final field in selectionSet.fields.values) {
    final nested = field.selectionSet;
    if (nested == null || nested.reuseFragment != null) continue;
    _registerInterfaceSelection(
      ctx: ctx,
      fragmentName: fragmentName,
      interfaceKey: nestedInterfaceKey(interfaceKey, field.responseKey),
      selectionSet: nested,
      parents: {
        for (final parent in parents)
          for (final key in ctx.interfaceWithParents(parent))
            if (ctx.fragmentInterfaceSelections[key]?.fields[field.responseKey]
                    ?.selectionSet
                case final inherited?)
              inherited.reuseFragment?.value ??
                  nestedInterfaceKey(key, field.responseKey),
      }.toList(),
    );
  }
}

Class _buildFragmentInterfaceClass({
  required DataEmitterContext ctx,
  required String interfaceKey,
  required SelectionSetIR selectionSet,
}) {
  final fieldsList = _buildFragmentInterfaceFieldSpecs(
    ctx: ctx,
    interfaceKey: interfaceKey,
    selectionSet: selectionSet,
  );

  return Class(
    (b) => b
      ..abstract = true
      ..name = builtClassName(interfaceKey)
      ..docs.addAll(ctx.docsForType(selectionSet.parentTypeName))
      ..implements.addAll(
        ctx.interfaceParents[interfaceKey]!
            .map((parent) => interfaceReference(ctx, parent)),
      )
      ..methods.addAll(
        fieldsList.map(
          (field) => _buildGetter(field, isOverride: false),
        ),
      ),
  );
}

List<Spec> _buildFragmentNestedInterfaces({
  required DataEmitterContext ctx,
  required String interfaceKey,
  required SelectionSetIR selectionSet,
}) {
  final specs = <Spec>[];
  for (final field in selectionSet.fields.values) {
    if (field.selectionSet == null ||
        field.selectionSet?.reuseFragment != null) {
      continue;
    }
    final nestedKey = nestedInterfaceKey(interfaceKey, field.responseKey);
    if (ctx.generatedInterfaces.add(nestedKey)) {
      specs.add(
        _buildFragmentInterfaceClass(
          ctx: ctx,
          interfaceKey: nestedKey,
          selectionSet: field.selectionSet!,
        ),
      );
    }
    specs.addAll(
      _buildFragmentNestedInterfaces(
        ctx: ctx,
        interfaceKey: nestedKey,
        selectionSet: field.selectionSet!,
      ),
    );
  }
  return specs;
}

List<FieldSpec> _buildFragmentInterfaceFieldSpecs({
  required DataEmitterContext ctx,
  required String interfaceKey,
  required SelectionSetIR selectionSet,
}) {
  final fieldsList = <FieldSpec>[];
  for (final selection in selectionSet.fields.values) {
    final fieldName = selection.responseKey.value;
    final propertyName = identifier(fieldName);
    final namedTypeName = selection.namedType.name.value;
    final namedTypeKind = selection.namedType.kind;

    final fragmentName = selection.selectionSet?.reuseFragment;
    Reference namedTypeRef;

    if (fragmentName != null) {
      namedTypeRef = fragmentInterfaceReference(
        ctx: ctx,
        fragmentName: fragmentName,
      );
    } else if (selection.selectionSet != null) {
      namedTypeRef = Reference(
        builtClassName("${interfaceKey}_$fieldName"),
      );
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

    fieldsList.add(
      FieldSpec(
        responseKey: fieldName,
        propertyName: propertyName,
        typeNode: selection.typeNode,
        namedType: selection.namedType,
        typeRef: typeRef,
        namedTypeRef: namedTypeRef,
        selectionSet: selection.selectionSet,
        description: description,
      ),
    );
  }
  return fieldsList;
}

Method _buildGetter(FieldSpec field, {required bool isOverride}) {
  return Method(
    (b) => b
      ..annotations.addAll(
        isOverride ? [refer("override")] : const <Expression>[],
      )
      ..docs.addAll(docLines(field.description))
      ..returns = field.typeRef
      ..type = MethodType.getter
      ..name = field.propertyName,
  );
}
