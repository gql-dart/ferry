import "package:code_builder/code_builder.dart";

import "../utils/naming.dart";

class EmitterField {
  final String name;
  final Reference typeRef;
  final bool isNullable;

  /// Whether `copyWith` narrows the parameter type of an overridden method.
  final bool isCovariant;

  /// Whether `copyWith` needs an `IsSet` parameter to match an overridden
  /// method, although the field cannot be set to null.
  final bool hasIgnoredIsSet;

  const EmitterField({
    required this.name,
    required this.typeRef,
    required this.isNullable,
    this.isCovariant = false,
    this.hasIgnoredIsSet = false,
  });
}

Method buildCopyWithMethod(String className, List<EmitterField> fields) {
  final parameters = <Parameter>[];
  final args = <String, Expression>{};

  for (final field in fields) {
    final paramType =
        field.isNullable ? field.typeRef : nullableTypeReference(field.typeRef);
    parameters.add(
      Parameter(
        (b) => b
          ..name = field.name
          ..type = paramType
          ..covariant = field.isCovariant
          ..named = true,
      ),
    );

    final isSetName = copyWithIsSetName(field.name);
    if (field.isNullable || field.hasIgnoredIsSet) {
      parameters.add(
        Parameter(
          (b) => b
            ..name = isSetName
            ..type = refer("bool")
            ..named = true
            ..defaultTo = const Code("false"),
        ),
      );
    }
    if (field.isNullable) {
      args[field.name] = conditionalExpression(
        refer(field.name).notEqualTo(literalNull).or(refer(isSetName)),
        refer(field.name),
        refer("this").property(field.name),
      );
    } else {
      args[field.name] =
          refer(field.name).ifNullThen(refer("this").property(field.name));
    }
  }

  final constructorCall = refer(className).call([], args);
  return Method(
    (b) => b
      ..name = "copyWith"
      ..returns = refer(className)
      ..optionalParameters.addAll(parameters)
      ..body = Block.of([constructorCall.returned.statement]),
  );
}

Method buildEqualsMethod(String className, List<String> comparisons) {
  final body = comparisons.isEmpty
      ? "return identical(this, other) || other is $className;"
      : "return identical(this, other) || "
          "(other is $className && ${comparisons.join(" && ")});";

  return Method(
    (b) => b
      ..name = "operator =="
      ..annotations.add(refer("override"))
      ..returns = refer("bool")
      ..requiredParameters.add(
        Parameter(
          (b) => b
            ..name = "other"
            ..type = refer("Object"),
        ),
      )
      ..body = Code(body),
  );
}

Method buildHashCodeGetter(List<String> entries) {
  final body = entries.length == 1
      ? const Code("return runtimeType.hashCode;")
      : entries.length <= 20
          ? Code("return Object.hash(${entries.join(", ")});")
          : Code("return Object.hashAll([${entries.join(", ")}]);");
  return Method(
    (b) => b
      ..annotations.add(refer("override"))
      ..name = "hashCode"
      ..type = MethodType.getter
      ..returns = refer("int")
      ..body = body,
  );
}

Method buildToStringMethod(String className, List<String> fieldNames) {
  final parts = fieldNames.map((name) => "$name: \$$name").join(", ");
  final value = fieldNames.isEmpty ? "$className()" : "$className($parts)";
  return Method(
    (b) => b
      ..annotations.add(refer("override"))
      ..name = "toString"
      ..returns = refer("String")
      ..body = Code("return '$value';"),
  );
}

Expression conditionalExpression(
  Expression condition,
  Expression whenTrue,
  Expression whenFalse,
) {
  return CodeExpression(
    Block.of([
      condition.code,
      const Code(" ? "),
      whenTrue.code,
      const Code(" : "),
      whenFalse.code,
    ]),
  );
}

Expression scalarFromJsonExpression({
  required String typeName,
  required Expression valueExpr,
  required Reference scalarType,
  required String? overrideType,
}) {
  if (shouldCoerceFloatFromJson(
    typeName: typeName,
    overrideType: overrideType,
  )) {
    return valueExpr.asA(refer("num")).property("toDouble").call([]);
  }
  return valueExpr.asA(scalarType);
}

bool shouldCoerceFloatFromJson({
  required String typeName,
  required String? overrideType,
}) {
  if (typeName != "Float") return false;
  if (overrideType == null) return true;
  final normalized = overrideType.replaceAll(" ", "");
  return normalized == "double" || normalized == "double?";
}

bool isBuiltinScalarName(String typeName) => switch (typeName) {
      "Int" => true,
      "Float" => true,
      "Boolean" => true,
      "ID" => true,
      "String" => true,
      _ => false,
    };

bool canUseListFromForBuiltinScalar(String typeName) =>
    isBuiltinScalarName(typeName) && typeName != "Float";

String copyWithIsSetName(String propertyName) =>
    identifier("${propertyName}IsSet");

Reference nullableTypeReference(Reference reference) {
  if (reference is FunctionType) {
    return reference.rebuild((b) => b..isNullable = true);
  }
  if (reference is TypeReference) {
    return reference.rebuild((b) => b..isNullable = true);
  }
  return TypeReference(
    (b) => b
      ..symbol = reference.symbol
      ..url = reference.url
      ..isNullable = true,
  );
}
