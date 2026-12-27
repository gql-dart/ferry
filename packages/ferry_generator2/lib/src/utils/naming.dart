const _reserved = <String>[
  "else",
  "assert",
  "enum",
  "in",
  "super",
  "switch",
  "extends",
  "is",
  "break",
  "this",
  "case",
  "throw",
  "catch",
  "false",
  "new",
  "true",
  "class",
  "final",
  "null",
  "try",
  "const",
  "finally",
  "continue",
  "for",
  "var",
  "void",
  "default",
  "rethrow",
  "while",
  "return",
  "with",
  "do",
  "if",
  "bool",
  "int",
  "double",
  "String",
  "Function",
  "Map",
  "List",
  "Set",
  "update",
  "values",
  "build",
  "replace",
  "toString",
  "hashCode",
  "copyWith",
  "runtimeType",
  "toJson",
  "fromJson",
  "serializer",
];

/// Names that generated classes refer to, or inherit from [Object]. A field
/// with one of these names would hide them.
const _memberReserved = <String>[
  "Object",
  "dynamic",
  "identical",
  "noSuchMethod",
  "num",
  "override",
];

const _enumReserved = <String>[
  "ArgumentError",
  "index",
  "name",
  "noSuchMethod",
];

String builtClassName(String name) => "G$name";

/// Two definitions can lead to the same class name, for example an operation
/// and a fragment `Info`, or the fields `a { b }` and `a_b`.
StateError duplicateNameError(String className) => StateError(
      "Several definitions generate the class $className. "
      "Rename one of the operations or fragments, or use a field alias.",
    );

String identifier(String raw) => _escapePrivate(
      _memberReserved.contains(raw) ? "G$raw" : _escapeReserved(raw),
    );

/// Like [identifier], for a field of an input or variables class.
///
/// With [useTriState] such classes refer to `Value`.
String inputIdentifier(String raw, {required bool useTriState}) =>
    useTriState && raw == "Value" ? "G$raw" : identifier(raw);

String enumValueIdentifier(String raw) =>
    _escapePrivate(_escapeEnumReserved(_escapeReserved(raw)));

String _escapeReserved(String raw) => _reserved.contains(raw) ? "G$raw" : raw;

String _escapeEnumReserved(String raw) =>
    _enumReserved.contains(raw) ? "G$raw" : raw;

String _escapePrivate(String raw) => raw.startsWith("_") ? "G$raw" : raw;
