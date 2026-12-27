import "package:code_builder/code_builder.dart";
import "package:gql/ast.dart";

import "../ir/model.dart";
import "../ir/names.dart";
import "../ir/types.dart";

class FragmentInfo {
  final FragmentName name;
  final TypeName typeCondition;
  final SelectionSetIR selectionSet;
  final Set<TypeName> inlineTypes;

  const FragmentInfo({
    required this.name,
    required this.typeCondition,
    required this.selectionSet,
    required this.inlineTypes,
  });
}

class FieldSpec {
  final String responseKey;
  final String propertyName;
  final TypeNode typeNode;
  final NamedTypeInfo namedType;
  final Reference typeRef;
  final Reference namedTypeRef;
  final SelectionSetIR? selectionSet;
  final String? description;

  /// Whether a class has to be generated for the nested selections, as opposed
  /// to using a class that another selection generates.
  final bool needsClass;

  /// Names of the data classes the class of this field has to implement,
  /// because a supertype declares the field with these types.
  final List<String> refines;

  const FieldSpec({
    required this.responseKey,
    required this.propertyName,
    required this.typeNode,
    required this.namedType,
    required this.typeRef,
    required this.namedTypeRef,
    required this.selectionSet,
    required this.description,
    this.needsClass = false,
    this.refines = const [],
  });
}

/// What other data classes need to know about a generated class to be a subtype
/// of it.
class DataClassShape {
  final String className;

  /// All fields including inherited ones, by response key.
  final Map<ResponseKey, FieldSpec> fields;

  /// Keys of all fragment interfaces the class implements.
  final Set<String> interfaceKeys;

  /// Properties for which `copyWith` has an `IsSet` parameter.
  final Set<String> isSetProperties;

  const DataClassShape({
    required this.className,
    required this.fields,
    required this.interfaceKeys,
    required this.isSetProperties,
  });
}

/// The classes generated for one selection set.
class DataClassNode {
  final SelectionSetIR selection;

  /// The only class, or the sealed base class if there are [variants].
  final DataClassShape base;
  final Map<TypeName, DataClassShape> variants;
  final DataClassShape? unknown;

  const DataClassNode({
    required this.selection,
    required this.base,
    this.variants = const {},
    this.unknown,
  });
}

String stripPrefix(String name) {
  if (name.startsWith("G")) {
    return name.substring(1);
  }
  return name;
}

Expression nullGuard(Expression valueExpr, Expression innerExpr) {
  return CodeExpression(
    Block.of([
      valueExpr.code,
      const Code(" == null ? null : "),
      innerExpr.code,
    ]),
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

TypeReference mapStringDynamicType() => TypeReference(
      (b) => b
        ..symbol = "Map"
        ..types.addAll([
          refer("String"),
          refer("dynamic"),
        ]),
    );

TypeReference listDynamicType() => TypeReference(
      (b) => b
        ..symbol = "List"
        ..types.add(refer("dynamic")),
    );
