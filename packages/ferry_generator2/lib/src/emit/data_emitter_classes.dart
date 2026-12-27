import "package:code_builder/code_builder.dart";
import "package:gql/ast.dart";

import "data_emitter_context.dart";
import "data_emitter_fields.dart";
import "data_emitter_json.dart";
import "data_emitter_types.dart";
import "emitter_helpers.dart";
import "fragment_interface_refs.dart";
import "selection_comparison.dart";
import "../ir/model.dart";
import "../ir/names.dart";
import "../utils/naming.dart";
import "../utils/docs.dart";

({List<Spec> specs, DataEmitterContext ctx}) buildOperationData({
  required DataEmitterContext ctx,
  required OperationDefinitionNode operation,
}) {
  if (operation.name == null) {
    return (specs: const <Spec>[], ctx: ctx);
  }
  final operationIr =
      ctx.document.operations[OperationName(operation.name!.value)];
  if (operationIr == null) {
    return (specs: const <Spec>[], ctx: ctx);
  }
  final resolved = operationIr.selection;
  final baseName = "${operation.name!.value}Data";
  return (
    specs: buildSelectionSetClasses(
      ctx: ctx,
      baseName: baseName,
      selectionSet: resolved,
      classImplements: const [],
      fragmentName: null,
    ),
    ctx: ctx,
  );
}

/// Builds the classes for [selectionSet].
///
/// [refines] are the names of data classes that the new classes have to be
/// subtypes of. [family] contains the selection sets of all classes that are
/// related that way, or is null if there are no others.
List<Spec> buildSelectionSetClasses({
  required DataEmitterContext ctx,
  required String baseName,
  required SelectionSetIR selectionSet,
  required List<Reference> classImplements,
  required String? fragmentName,
  List<String> refines = const [],
  List<SelectionSetIR>? family,
}) {
  final className = builtClassName(baseName);
  final existing = ctx.generatedClasses[className];
  if (existing != null) {
    if (existing.parentTypeName != selectionSet.parentTypeName ||
        !isSameSelection(existing, selectionSet)) {
      throw duplicateNameError(className);
    }
    return [];
  }
  ctx.generatedClasses[className] = selectionSet;

  final targets = [for (final name in refines) ctx.dataClassNodes[name]!];
  final selection = _alignTypeConditions(ctx, selectionSet, targets);
  final nested = _NestedClasses(selection, family);
  final parentType = selection.parentTypeName;
  final baseImplements = fragmentInterfaceRefs(
    ctx: ctx,
    fragmentSpreads: selection.unconditionalFragmentSpreads,
    parentTypeName: parentType,
    fields: selection.fields,
    baseImplements: classImplements,
  );
  final baseTargets = [
    for (final target in targets) _commonTarget(ctx, target, selection),
  ];
  final baseInterfaceKeys = _interfaceKeys(ctx, baseImplements, baseTargets);
  final baseFields = buildFieldSpecs(
    ctx: ctx,
    baseName: baseName,
    selectionSet: selection,
    parents: baseTargets,
    interfaceKeys: baseInterfaceKeys,
    canReuseFragment: nested.canReuseFragment,
  );
  final baseImplementsWithTargets = [
    ...baseImplements,
    ..._classReferences(baseTargets),
  ];

  if (selection.inlineFragments.isEmpty) {
    final shape = _shape(className, baseFields, baseInterfaceKeys, baseTargets);
    ctx.dataClassNodes[className] =
        DataClassNode(selection: selection, base: shape);
    return [
      _buildConcreteClass(
        ctx: ctx,
        className: className,
        docs: ctx.docsForType(parentType),
        fields: baseFields,
        implementsRefs: baseImplementsWithTargets,
        extendsRef: null,
        superFields: const [],
        usesSuperToJson: false,
        inferredTypename: _defaultTypenameForObjectType(ctx, parentType),
        refinedTypes: baseTargets,
        hasSubclasses: family != null,
      ),
      ..._buildNestedClasses(ctx, baseName, baseFields, baseImplements, nested),
    ];
  }

  final baseShape = DataClassShape(
    className: className,
    fields: {
      for (final field in baseFields) ResponseKey(field.responseKey): field,
    },
    interfaceKeys: baseInterfaceKeys,
    // The sealed class has no copyWith, but inherits those of its supertypes.
    isSetProperties: {
      for (final target in baseTargets) ...target.isSetProperties,
    },
  );
  final variants = <TypeName, DataClassShape>{};
  final inlineTypeNames =
      selection.inlineFragments.keys.map((typeName) => typeName.value).toList();
  final whenExtension = _buildWhenExtension(
    ctx: ctx,
    baseName: baseName,
    parentTypeName: parentType,
    inlineTypeNames: inlineTypeNames,
  );
  final specs = <Spec>[
    _buildPolymorphicBaseClass(
      ctx: ctx,
      className: className,
      docs: ctx.docsForType(parentType),
      parentTypeName: parentType,
      baseFields: baseFields,
      inlineTypeNames: inlineTypeNames,
      implementsRefs: baseImplementsWithTargets,
    ),
    if (whenExtension != null) whenExtension,
    ..._buildNestedClasses(ctx, baseName, baseFields, baseImplements, nested),
  ];

  for (final MapEntry(key: typeName, value: inlineSelection)
      in selection.inlineFragments.entries) {
    final inlineBaseName = "${baseName}__as${typeName.value}";
    final inlineClassName = builtClassName(inlineBaseName);
    final variantTargets = _variantTargets(
      targets,
      baseTargets,
      (target) => _targetFor(ctx, target, _typesOf(ctx, selection, typeName)),
    );
    final inlineImplements = fragmentInterfaceRefs(
      ctx: ctx,
      fragmentSpreads: inlineSelection.unconditionalFragmentSpreads,
      parentTypeName: typeName,
      fields: {...selection.fields, ...inlineSelection.fields},
      baseImplements: classImplements,
    );
    final fragmentInfo = fragmentName == null
        ? null
        : ctx.fragmentInfo[FragmentName(fragmentName)];
    if (fragmentInfo != null && fragmentInfo.inlineTypes.contains(typeName)) {
      inlineImplements.add(
        refer(
          builtClassName(
            inlineInterfaceKey(FragmentName(fragmentName!), typeName),
          ),
        ),
      );
    }
    final parents = [baseShape, ...variantTargets];
    final interfaceKeys = _interfaceKeys(ctx, inlineImplements, parents);
    final inlineFields = _inheritFields(
      baseFields,
      buildFieldSpecs(
        ctx: ctx,
        baseName: inlineBaseName,
        selectionSet: inlineSelection,
        parents: parents,
        interfaceKeys: interfaceKeys,
        canReuseFragment: nested.canReuseFragment,
      ),
    );
    variants[typeName] =
        _shape(inlineClassName, inlineFields, interfaceKeys, parents);
    specs.add(
      _buildConcreteClass(
        ctx: ctx,
        className: inlineClassName,
        docs: ctx.docsForType(typeName),
        fields: inlineFields,
        implementsRefs: [
          ...inlineImplements,
          ..._classReferences(variantTargets),
        ],
        extendsRef: refer(className),
        superFields: baseFields,
        usesSuperToJson: true,
        inferredTypename: _defaultTypenameForObjectType(ctx, typeName),
        refinedTypes: [...baseTargets, ...variantTargets],
        hasSubclasses: family != null,
      ),
    );
    specs.addAll(
      _buildNestedClasses(
        ctx,
        inlineBaseName,
        inlineFields.where((field) => !baseFields.contains(field)).toList(),
        inlineImplements,
        nested,
      ),
    );
  }

  final unknownName = builtClassName("${baseName}__unknown");
  final unknownTargets = _variantTargets(
    targets,
    baseTargets,
    (target) => _targetFor(ctx, target, _unmatchedTypes(ctx, selection)),
  );
  final unknownParents = [baseShape, ...unknownTargets];
  specs.add(
    _buildConcreteClass(
      ctx: ctx,
      className: unknownName,
      docs: ctx.docsForType(parentType),
      fields: baseFields,
      implementsRefs: [
        ...baseImplements,
        ..._classReferences(unknownTargets),
      ],
      extendsRef: refer(className),
      superFields: baseFields,
      usesSuperToJson: true,
      inferredTypename: null,
      refinedTypes: [...baseTargets, ...unknownTargets],
      hasSubclasses: family != null,
    ),
  );

  ctx.dataClassNodes[className] = DataClassNode(
    selection: selection,
    base: baseShape,
    variants: variants,
    unknown: _shape(unknownName, baseFields, baseInterfaceKeys, unknownParents),
  );
  return specs;
}

/// Decides how the nested selections of one selection set relate to each other.
class _NestedClasses {
  final SelectionSetIR _selection;
  final List<SelectionSetIR>? _family;

  _NestedClasses(this._selection, this._family);

  /// Whether classes for [key] can be subtypes of each other.
  bool _isShared(ResponseKey key) =>
      _family != null || _selection.fields.containsKey(key);

  Iterable<SelectionSetIR> _nestedSelections(ResponseKey key) sync* {
    for (final member in _family ?? [_selection]) {
      for (final selection in [member, ...member.inlineFragments.values]) {
        if (selection.fields[key]?.selectionSet case final nested?) {
          yield nested;
        }
      }
    }
  }

  /// The class of a fragment cannot be a supertype: it may be sealed and in a
  /// different library.
  bool canReuseFragment(FieldIR field) =>
      !_isShared(field.responseKey) ||
      _nestedSelections(field.responseKey).every(
        (nested) => nested.reuseFragment == field.selectionSet!.reuseFragment,
      );

  List<SelectionSetIR>? familyFor(ResponseKey key) {
    if (!_isShared(key)) return null;
    final nested = _nestedSelections(key).toList();
    return nested.every((other) => isSameSelection(nested.first, other))
        ? null
        : nested;
  }
}

DataClassShape _shape(
  String className,
  List<FieldSpec> fields,
  Set<String> interfaceKeys,
  Iterable<DataClassShape> parents,
) =>
    DataClassShape(
      className: className,
      fields: {
        for (final field in fields) ResponseKey(field.responseKey): field,
      },
      interfaceKeys: interfaceKeys,
      isSetProperties: {
        for (final field in fields)
          if (isNullableField(field)) field.propertyName,
        for (final parent in parents) ...parent.isSetProperties,
      },
    );

Set<String> _interfaceKeys(
  DataEmitterContext ctx,
  List<Reference> implementsRefs,
  Iterable<DataClassShape> parents,
) =>
    {
      for (final reference in implementsRefs)
        if (interfaceKeyOf(ctx, reference) case final key?)
          ...ctx.interfaceWithParents(key),
      for (final parent in parents) ...parent.interfaceKeys,
    };

List<Reference> _classReferences(Iterable<DataClassShape> classes) => [
      for (final name in {for (final shape in classes) shape.className})
        refer(name),
    ];

/// Combines [baseFields] with the fields of a subclass. A field of the base
/// class is only declared again if the subclass gives it a different type.
List<FieldSpec> _inheritFields(
  List<FieldSpec> baseFields,
  List<FieldSpec> ownFields,
) {
  final ownByKey = {for (final field in ownFields) field.responseKey: field};
  return [
    for (final field in baseFields)
      if (ownByKey.remove(field.responseKey) case final own?
          when own.typeRef != field.typeRef)
        own
      else
        field,
    ...ownByKey.values,
  ];
}

Set<String> _possibleTypes(DataEmitterContext ctx, TypeName typeName) =>
    ctx.schema.possibleTypesOf(typeName.value);

TypeName? _conditionFor(
  DataEmitterContext ctx,
  SelectionSetIR selection,
  String concreteType,
) {
  final condition = ctx.schema.dispatchCondition(
    parentType: selection.parentTypeName.value,
    conditions: selection.inlineFragments.keys.map((name) => name.value),
    concreteType: concreteType,
  );
  return condition == null ? null : TypeName(condition);
}

/// The concrete types that the class for [typeCondition] is used for.
Set<String> _typesOf(
  DataEmitterContext ctx,
  SelectionSetIR selection,
  TypeName typeCondition,
) {
  final parentTypes = _possibleTypes(ctx, selection.parentTypeName);
  return {
    for (final type in _possibleTypes(ctx, typeCondition))
      if ((parentTypes.isEmpty || parentTypes.contains(type)) &&
          _conditionFor(ctx, selection, type) == typeCondition)
        type,
  };
}

/// The concrete types that no type condition of [selection] matches.
Set<String> _unmatchedTypes(DataEmitterContext ctx, SelectionSetIR selection) =>
    {
      for (final type in _possibleTypes(ctx, selection.parentTypeName))
        if (_conditionFor(ctx, selection, type) == null) type,
    };

/// The class of [target] that represents objects of [types].
///
/// [_alignTypeConditions] makes sure that there is only one.
DataClassShape _targetFor(
  DataEmitterContext ctx,
  DataClassNode target,
  Set<String> types,
) {
  if (target.variants.isEmpty) return target.base;
  final condition =
      types.isEmpty ? null : _conditionFor(ctx, target.selection, types.first);
  return target.variants[condition] ?? target.unknown!;
}

/// The most specific class of [target] that all classes for [selection] can be
/// subtypes of.
DataClassShape _commonTarget(
  DataEmitterContext ctx,
  DataClassNode target,
  SelectionSetIR selection,
) {
  if (target.variants.isEmpty) return target.base;
  final types = _possibleTypes(ctx, selection.parentTypeName);
  if (selection.inlineFragments.isEmpty) return _targetFor(ctx, target, types);
  final conditions = ctx.schema.dispatchOrder(
    parentType: target.selection.parentTypeName.value,
    conditions: target.variants.keys.map((name) => name.value),
  );
  for (final condition in conditions) {
    if (types.isNotEmpty &&
        ctx.schema.possibleTypesOf(condition).containsAll(types)) {
      return target.variants[TypeName(condition)]!;
    }
  }
  return target.base;
}

/// The classes a subclass has to implement in addition to [baseTargets], which
/// its sealed base class already implements.
List<DataClassShape> _variantTargets(
  List<DataClassNode> targets,
  List<DataClassShape> baseTargets,
  DataClassShape Function(DataClassNode target) targetFor,
) {
  final baseNames = {for (final target in baseTargets) target.className};
  return [
    for (final shape in targets.map(targetFor))
      if (!baseNames.contains(shape.className)) shape,
  ];
}

/// Splits type conditions of [selection] until every resulting class has a
/// single counterpart in each of [targets].
SelectionSetIR _alignTypeConditions(
  DataEmitterContext ctx,
  SelectionSetIR selection,
  List<DataClassNode> targets,
) {
  bool isAligned(Set<String> types) => targets.every(
        (target) =>
            types
                .map((type) => _targetFor(ctx, target, {type}).className)
                .toSet()
                .length <=
            1,
      );

  final inlineFragments = <TypeName, SelectionSetIR>{};
  void split(Set<String> types, SelectionSetIR? source) {
    for (final type in types) {
      inlineFragments[TypeName(type)] = SelectionSetIR(
        parentTypeName: TypeName(type),
        fields: source?.fields ?? const {},
        inlineFragments: const {},
        fragmentSpreads: source?.fragmentSpreads ?? const {},
        unconditionalFragmentSpreads:
            source?.unconditionalFragmentSpreads ?? const {},
        reuseFragment: null,
      );
    }
  }

  for (final MapEntry(:key, :value) in selection.inlineFragments.entries) {
    final types = _typesOf(ctx, selection, key);
    if (isAligned(types)) {
      inlineFragments[key] = value;
    } else {
      split(types, value);
    }
  }
  final unmatched = _unmatchedTypes(ctx, selection);
  if (!isAligned(unmatched)) split(unmatched, null);

  return inlineFragments.length == selection.inlineFragments.length &&
          inlineFragments.keys.every(selection.inlineFragments.containsKey)
      ? selection
      : selection.copyWith(inlineFragments: inlineFragments);
}

/// Builds the `case` clauses that select the class for a `__typename`.
List<Code> _buildTypeSwitchCases({
  required DataEmitterContext ctx,
  required TypeName parentTypeName,
  required List<String> inlineTypeNames,
  required String Function(String typeName) returnStatement,
}) {
  final usedCaseTypeNames = <String>{};
  final switchCases = <Code>[];
  final orderedTypeNames = ctx.schema.dispatchOrder(
    parentType: parentTypeName.value,
    conditions: inlineTypeNames,
  );
  for (final typeName in orderedTypeNames) {
    final typeDef = ctx.schema.lookupType(NameNode(value: typeName));
    final concreteCaseTypes = typeDef is ObjectTypeDefinitionNode
        ? <String>{typeName}
        : (ctx.schema.possibleTypesMap()[typeName] ?? const <String>{});
    final unusedCaseTypes =
        concreteCaseTypes.difference(usedCaseTypeNames).toList()..sort();
    if (unusedCaseTypes.isEmpty) continue;
    usedCaseTypeNames.addAll(unusedCaseTypes);

    for (final caseType in unusedCaseTypes) {
      switchCases.add(Code("case '$caseType':"));
    }
    switchCases.add(Code(returnStatement(typeName)));
  }
  return switchCases;
}

Extension? _buildWhenExtension({
  required DataEmitterContext ctx,
  required String baseName,
  required TypeName parentTypeName,
  required List<String> inlineTypeNames,
}) {
  if (inlineTypeNames.isEmpty) return null;
  if (!ctx.config.whenExtensionConfig.generateWhenExtensionMethod &&
      !ctx.config.whenExtensionConfig.generateMaybeWhenExtensionMethod) {
    return null;
  }

  final className = builtClassName(baseName);
  final usedNames = <String>{"orElse", "_T"};
  final paramNames = <String, String>{};

  String uniqueParamName(String typeName) {
    var name = identifier(_uncapitalize(typeName));
    while (usedNames.contains(name)) {
      name = identifier("g$name");
    }
    usedNames.add(name);
    return name;
  }

  for (final typeName in inlineTypeNames) {
    paramNames[typeName] = uniqueParamName(typeName);
  }

  List<Code> buildSwitchCases(
    String Function(String typeName) returnStatement,
  ) =>
      _buildTypeSwitchCases(
        ctx: ctx,
        parentTypeName: parentTypeName,
        inlineTypeNames: inlineTypeNames,
        returnStatement: returnStatement,
      );

  final methods = <Method>[];
  if (ctx.config.whenExtensionConfig.generateWhenExtensionMethod) {
    final switchCases = buildSwitchCases(
      (typeName) =>
          "return ${paramNames[typeName]}(this as ${builtClassName("${baseName}__as$typeName")});",
    );
    methods.add(
      Method(
        (b) => b
          ..name = "when"
          ..returns = refer("_T")
          ..types.add(refer("_T"))
          ..optionalParameters.addAll([
            for (final typeName in inlineTypeNames)
              Parameter(
                (b) => b
                  ..name = paramNames[typeName]!
                  ..type = FunctionType(
                    (b) => b
                      ..returnType = refer("_T")
                      ..requiredParameters.add(
                        refer(
                          builtClassName("${baseName}__as$typeName"),
                        ),
                      ),
                  )
                  ..named = true
                  ..required = true,
              ),
            Parameter(
              (b) => b
                ..name = "orElse"
                ..type = FunctionType((b) => b..returnType = refer("_T"))
                ..named = true
                ..required = true,
            ),
          ])
          ..body = Block.of([
            const Code("switch(G__typename) {"),
            ...switchCases,
            const Code("default: return orElse();"),
            const Code("}"),
          ]),
      ),
    );
  }

  if (ctx.config.whenExtensionConfig.generateMaybeWhenExtensionMethod) {
    final switchCases = buildSwitchCases(
      (typeName) =>
          "return ${paramNames[typeName]} == null ? orElse() : ${paramNames[typeName]}(this as ${builtClassName("${baseName}__as$typeName")});",
    );
    methods.add(
      Method(
        (b) => b
          ..name = "maybeWhen"
          ..returns = refer("_T")
          ..types.add(refer("_T"))
          ..optionalParameters.addAll([
            for (final typeName in inlineTypeNames)
              Parameter(
                (b) => b
                  ..name = paramNames[typeName]!
                  ..type = FunctionType(
                    (b) => b
                      ..returnType = refer("_T")
                      ..isNullable = true
                      ..requiredParameters.add(
                        refer(
                          builtClassName("${baseName}__as$typeName"),
                        ),
                      ),
                  )
                  ..named = true
                  ..required = false,
              ),
            Parameter(
              (b) => b
                ..name = "orElse"
                ..type = FunctionType((b) => b..returnType = refer("_T"))
                ..named = true
                ..required = true,
            ),
          ])
          ..body = Block.of([
            const Code("switch(G__typename) {"),
            ...switchCases,
            const Code("default: return orElse();"),
            const Code("}"),
          ]),
      ),
    );
  }

  return Extension(
    (b) => b
      ..name = "${className}WhenExtension"
      ..on = refer(className)
      ..methods.addAll(methods),
  );
}

String _uncapitalize(String value) {
  if (value.isEmpty) return value;
  return "${value[0].toLowerCase()}${value.substring(1)}";
}

List<Spec> _buildNestedClasses(
  DataEmitterContext ctx,
  String baseName,
  List<FieldSpec> fieldsList,
  List<Reference> parentInterfaces,
  _NestedClasses nested,
) {
  final interfaceKeys = [
    for (final reference in parentInterfaces)
      if (interfaceKeyOf(ctx, reference) case final key?) key,
  ];
  final specs = <Spec>[];
  for (final field in fieldsList) {
    if (!field.needsClass) continue;
    final responseKey = ResponseKey(field.responseKey);
    final inheritedKeys = {
      for (final name in field.refines)
        ...ctx.dataClassNodes[name]!.base.interfaceKeys,
    };
    specs.addAll(
      buildSelectionSetClasses(
        ctx: ctx,
        baseName: "${baseName}_${field.responseKey}",
        selectionSet: field.selectionSet!,
        classImplements: [
          for (final key in nestedInterfaceKeys(
            ctx: ctx,
            parentInterfaces: interfaceKeys,
            field: responseKey,
          ))
            if (!inheritedKeys.contains(key)) interfaceReference(ctx, key),
        ],
        fragmentName: null,
        refines: field.refines,
        family: nested.familyFor(responseKey),
      ),
    );
  }
  return specs;
}

Class _buildPolymorphicBaseClass({
  required DataEmitterContext ctx,
  required String className,
  required List<String> docs,
  required TypeName parentTypeName,
  required List<FieldSpec> baseFields,
  required List<String> inlineTypeNames,
  required List<Reference> implementsRefs,
}) {
  return Class(
    (b) => b
      ..name = className
      ..abstract = true
      ..sealed = true
      ..docs.addAll(docs)
      ..implements.addAll(implementsRefs)
      ..fields.addAll(baseFields.map(_buildField))
      ..constructors.addAll([
        _buildConstructor(ctx, baseFields, null),
        _buildFromJsonFactory(ctx, className, parentTypeName, inlineTypeNames),
      ])
      ..methods.add(
        _buildToJsonMethod(ctx, baseFields, usesSuper: false),
      ),
  );
}

Class _buildConcreteClass({
  required DataEmitterContext ctx,
  required String className,
  required List<String> docs,
  required List<FieldSpec> fields,
  required List<Reference> implementsRefs,
  required Reference? extendsRef,
  required List<FieldSpec> superFields,
  required bool usesSuperToJson,
  required String? inferredTypename,
  required List<DataClassShape> refinedTypes,
  required bool hasSubclasses,
}) {
  // The super method also converts fields that are redeclared here.
  final superKeys = {for (final field in superFields) field.responseKey};
  final toJsonFields = usesSuperToJson
      ? fields.where((field) => !superKeys.contains(field.responseKey)).toList()
      : fields;
  final methods = <Method>[
    _buildToJsonMethod(ctx, toJsonFields, usesSuper: usesSuperToJson),
  ];
  if (ctx.config.generateCopyWith) {
    methods.add(
      buildCopyWithMethod(
        className,
        fields
            .map(
              (field) => _copyWithField(field, refinedTypes),
            )
            .toList(),
      ),
    );
  }
  if (ctx.config.generateEquals) {
    final comparisons = fields
        .map(
          (field) => _equalsExpressionForTypeNode(
            ctx,
            field.typeNode,
            field.propertyName,
            "other.${field.propertyName}",
          ),
        )
        .toList();
    methods.add(
      buildEqualsMethod(
        className,
        [
          if (hasSubclasses || refinedTypes.isNotEmpty)
            "runtimeType == other.runtimeType",
          ...comparisons,
        ],
      ),
    );
  }
  if (ctx.config.generateHashCode) {
    final entries = [
      "runtimeType",
      ...fields.map(
        (field) => _hashExpressionForTypeNode(
          ctx,
          field.typeNode,
          field.propertyName,
        ),
      ),
    ];
    methods.add(buildHashCodeGetter(entries));
  }
  if (ctx.config.generateToString) {
    methods.add(
      buildToStringMethod(
        className,
        fields.map((field) => field.propertyName).toList(),
      ),
    );
  }

  return Class(
    (b) => b
      ..name = className
      ..docs.addAll(docs)
      ..implements.addAll(implementsRefs)
      ..extend = extendsRef
      ..fields.addAll(
        fields.where((field) => !superFields.contains(field)).map(_buildField),
      )
      ..constructors.addAll([
        _buildConstructor(
          ctx,
          fields,
          extendsRef,
          superFields: superFields,
          inferredTypename: inferredTypename,
        ),
        _buildConcreteFromJson(ctx, className, fields),
      ])
      ..methods.addAll(methods),
  );
}

/// Describes a `copyWith` parameter of a class that implements [refinedTypes].
///
/// Their `copyWith` methods have to be overridden with a compatible signature.
EmitterField _copyWithField(
  FieldSpec field,
  List<DataClassShape> refinedTypes,
) {
  final key = ResponseKey(field.responseKey);
  final isNullable = isNullableField(field);
  return EmitterField(
    name: field.propertyName,
    typeRef: field.typeRef,
    isNullable: isNullable,
    isCovariant: refinedTypes.any((type) {
      final inherited = type.fields[key]?.typeRef;
      return inherited != null &&
          nullableTypeReference(inherited) !=
              nullableTypeReference(field.typeRef);
    }),
    hasIgnoredIsSet: !isNullable &&
        refinedTypes
            .any((type) => type.isSetProperties.contains(field.propertyName)),
  );
}

Constructor _buildConstructor(
  DataEmitterContext ctx,
  List<FieldSpec> fieldsList,
  Reference? extendsRef, {
  List<FieldSpec> superFields = const [],
  String? inferredTypename,
}) {
  final wrapFields = fieldsList
      .where((field) => !superFields.contains(field))
      .where(
        (field) => ctx.collections.needsWrapper(field.typeNode),
      )
      .toList();
  final wrapFieldNames = wrapFields.map((field) => field.propertyName).toSet();

  final namedParameters = fieldsList.map((field) {
    final isRequired = field.typeRef is TypeReference
        ? !((field.typeRef as TypeReference).isNullable ?? false)
        : true;
    final shouldWrap = wrapFieldNames.contains(field.propertyName);
    final useToThis = !superFields.contains(field) && !shouldWrap;
    final defaultTypename =
        field.propertyName == "G__typename" ? inferredTypename : null;
    return Parameter(
      (b) {
        b
          ..name = field.propertyName
          ..named = true
          ..required = isRequired && defaultTypename == null
          ..toThis = useToThis
          ..type = useToThis ? null : field.typeRef;
        if (defaultTypename != null) {
          b.defaultTo = literalString(defaultTypename).code;
        }
      },
    );
  });

  final initializers = <Code>[];
  for (final field in wrapFields) {
    final propertyName = field.propertyName;
    final wrapper = ctx.collections.wrapConstructor(
      node: field.typeNode,
      propertyName: propertyName,
    );
    initializers.add(Code("$propertyName = $wrapper"));
  }
  if (extendsRef != null && superFields.isNotEmpty) {
    final args = superFields
        .map((field) => "${field.propertyName}: ${field.propertyName}")
        .join(", ");
    initializers.add(Code("super($args)"));
  }

  return Constructor(
    (b) => b
      ..constant = wrapFields.isEmpty && extendsRef == null
      ..optionalParameters.addAll(namedParameters)
      ..initializers.addAll(initializers),
  );
}

String? _defaultTypenameForObjectType(
  DataEmitterContext ctx,
  TypeName typeName,
) {
  return ctx.schema.lookupTypeAs<ObjectTypeDefinitionNode>(
            NameNode(value: typeName.value),
          ) !=
          null
      ? typeName.value
      : null;
}

Constructor _buildFromJsonFactory(
  DataEmitterContext ctx,
  String className,
  TypeName parentTypeName,
  List<String> inlineTypeNames,
) {
  final switchCases = _buildTypeSwitchCases(
    ctx: ctx,
    parentTypeName: parentTypeName,
    inlineTypeNames: inlineTypeNames,
    returnStatement: (typeName) =>
        "return ${builtClassName("${stripPrefix(className)}__as$typeName")}.fromJson(json);",
  );
  final body = [
    Code("switch(json['__typename'] as String) {"),
    ...switchCases,
    Code(
      "default: return ${builtClassName("${stripPrefix(className)}__unknown")}.fromJson(json);",
    ),
    Code("}"),
  ];

  return Constructor(
    (b) => b
      ..name = "fromJson"
      ..factory = true
      ..requiredParameters.add(
        Parameter((b) => b
          ..name = "json"
          ..type = refer("Map<String, dynamic>")),
      )
      ..body = Block.of(body),
  );
}

Constructor _buildConcreteFromJson(
  DataEmitterContext ctx,
  String className,
  List<FieldSpec> fieldsList,
) {
  final args = <String, Expression>{};
  for (final field in fieldsList) {
    args[field.propertyName] = fromJsonExpression(ctx: ctx, field: field);
  }
  final constructorCall = refer(className).call([], args);

  return Constructor(
    (b) => b
      ..name = "fromJson"
      ..factory = true
      ..requiredParameters.add(
        Parameter((b) => b
          ..name = "json"
          ..type = mapStringDynamicType()),
      )
      ..body = Block.of([constructorCall.returned.statement]),
  );
}

Method _buildToJsonMethod(
  DataEmitterContext ctx,
  List<FieldSpec> fieldsList, {
  required bool usesSuper,
}) {
  final statements = <Code>[];
  if (usesSuper) {
    statements.add(const Code(r"final _$result = super.toJson();"));
  } else {
    statements.add(const Code(r"final _$result = <String, dynamic>{};"));
  }
  for (final field in fieldsList) {
    Expression valueRef = refer("this").property(field.propertyName);
    if (isNullableField(field)) {
      final localName = "_\$${field.propertyName}Value";
      statements.add(Code("final $localName = this.${field.propertyName};"));
      valueRef = refer(localName);
    }
    final target = refer(r"_$result").index(literalString(field.responseKey));
    final valueExpr = toJsonExpression(
      ctx: ctx,
      field: field,
      valueExpr: valueRef,
    );
    statements.add(target.assign(valueExpr).statement);
  }
  statements.add(refer(r"_$result").returned.statement);

  return Method(
    (b) => b
      ..name = "toJson"
      ..returns = mapStringDynamicType()
      ..body = Block.of(statements),
  );
}

Field _buildField(FieldSpec field) => Field(
      (b) => b
        ..name = field.propertyName
        ..docs.addAll(docLines(field.description))
        ..type = field.typeRef
        ..modifier = FieldModifier.final$,
    );

bool _requiresDeepList(TypeNode node, DataEmitterContext ctx) {
  if (node is ListTypeNode) return true;
  if (node is NamedTypeNode) {
    return isMapOverride(ctx: ctx, typeName: node.name.value);
  }
  return false;
}

String _equalsExpressionForTypeNode(
  DataEmitterContext ctx,
  TypeNode node,
  String left,
  String right,
) {
  // Avoid collision with the `operator ==(Object other)` parameter name.
  final leftExpr = left == "other" ? "this.other" : left;
  if (node is ListTypeNode) {
    ctx.needsUtilsImport = true;
    final helper =
        _requiresDeepList(node.type, ctx) ? "listEqualsDeep" : "listEquals";
    return "$utilsPrefix$helper($leftExpr, $right)";
  }
  if (node is NamedTypeNode) {
    final typeName = node.name.value;
    if (isMapOverride(ctx: ctx, typeName: typeName)) {
      ctx.needsUtilsImport = true;
      return "${utilsPrefix}deepEquals($leftExpr, $right)";
    }
    return "$leftExpr == $right";
  }
  throw StateError("Invalid type node");
}

String _hashExpressionForTypeNode(
  DataEmitterContext ctx,
  TypeNode node,
  String value,
) {
  if (node is ListTypeNode) {
    ctx.needsUtilsImport = true;
    final helper =
        _requiresDeepList(node.type, ctx) ? "listHashDeep" : "listHash";
    return "$utilsPrefix$helper($value)";
  }
  if (node is NamedTypeNode) {
    final typeName = node.name.value;
    if (isMapOverride(ctx: ctx, typeName: typeName)) {
      ctx.needsUtilsImport = true;
      return "${utilsPrefix}deepHash($value)";
    }
    return value;
  }
  throw StateError("Invalid type node");
}
