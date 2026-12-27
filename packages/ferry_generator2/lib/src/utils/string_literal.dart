import "package:code_builder/code_builder.dart";

/// Emits [value] as a single-quoted Dart string literal that evaluates to
/// exactly [value].
///
/// `literalString` leaves `$` and backslashes as they are, so arbitrary user
/// text could turn into interpolations or escape sequences.
Expression escapedStringLiteral(String value) {
  final buffer = StringBuffer("'");
  for (final rune in value.runes) {
    switch (rune) {
      case 0x5C:
        buffer.write(r"\\");
      case 0x27:
        buffer.write(r"\'");
      case 0x24:
        buffer.write(r"\$");
      case 0x0A:
        buffer.write(r"\n");
      case 0x0D:
        buffer.write(r"\r");
      case 0x09:
        buffer.write(r"\t");
      default:
        if (rune < 0x20 || rune == 0x7F || rune == 0x2028 || rune == 0x2029) {
          buffer.write("\\u{${rune.toRadixString(16)}}");
        } else {
          buffer.writeCharCode(rune);
        }
    }
  }
  buffer.write("'");
  return CodeExpression(Code(buffer.toString()));
}
