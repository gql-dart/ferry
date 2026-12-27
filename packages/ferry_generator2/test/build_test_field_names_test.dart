@TestOn('vm')

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:ferry_generator2/ferry_generator2.dart';
import 'package:test/test.dart';

import 'test_utils.dart';

const _package = 'ferry_generator2';
const _schemaPath = '$_package|lib/schema.graphql';

/// Valid GraphQL names that mean something in Dart or in generated code.
const _names = [
  // Types and functions from dart:core that generated code refers to.
  ...['ArgumentError', 'Iterable', 'List', 'Map', 'MapEntry', 'Null'],
  ...['Object', 'Set', 'String', 'bool', 'double', 'dynamic', 'identical'],
  ...['int', 'num', 'override', 'pragma', 'Never', 'DateTime', 'Function'],
  // Members of generated classes.
  ...['copyWith', 'fromJson', 'hashCode', 'noSuchMethod', 'runtimeType'],
  ...['toJson', 'toString', 'values', 'index', 'name', 'when', 'maybeWhen'],
  // Parameters and variables in generated methods.
  ...['json', 'other', 'orElse', 'value', 'result', 'data', 'vars', 'key'],
  ...['entry', 'e', 'i', 'item', 'operation', 'context', 'document', 'T'],
  // Types from imported packages.
  ...['Value', 'Request', 'Operation', 'DocumentNode', 'OperationRequest'],
  // Keywords.
  ...['abstract', 'as', 'assert', 'async', 'await', 'base', 'break', 'case'],
  ...['catch', 'class', 'const', 'continue', 'covariant', 'default', 'do'],
  ...['else', 'enum', 'export', 'extends', 'extension', 'external', 'factory'],
  ...['final', 'finally', 'for', 'get', 'hide', 'if', 'implements', 'import'],
  ...['in', 'interface', 'is', 'late', 'library', 'mixin', 'new', 'of', 'on'],
  ...['operator', 'part', 'required', 'rethrow', 'return', 'sealed', 'set'],
  ...['show', 'static', 'super', 'switch', 'sync', 'this', 'throw', 'try'],
  ...['type', 'typedef', 'var', 'void', 'while', 'with', 'yield', '_private'],
];

String _schema() {
  final buffer = StringBuffer('interface Node { id: ID! }\n');
  for (final name in _names) {
    buffer.writeln('''
type Type_$name implements Node {
  id: ID! $name: String count: Int! size: Float! sizes: [Float!] tags: [String!]
}
type Object_$name implements Node { id: ID! $name: Node! price: Float }
input Input_$name { $name: String count: Int! sizes: [Float!] self: Input_$name }
input OneOf_$name @oneOf { $name: String count: [Int!] }
input List_$name { $name: [Float!]! }
enum Enum_$name { A $name }
''');
  }
  buffer.writeln('type Query { node: Node!');
  for (final name in _names) {
    buffer.writeln(
      'f_$name($name: Float, arg1: Input_$name, arg2: [List_$name!], '
      'arg3: Enum_$name): Type_$name! o_$name: Object_$name!',
    );
  }
  buffer.writeln('}');
  return buffer.toString();
}

String _query(String name) => '''
query Q_$name(\$$name: Float, \$arg1: Input_$name, \$arg2: [List_$name!], \$arg3: Enum_$name) {
  f_$name($name: \$$name, arg1: \$arg1, arg2: \$arg2, arg3: \$arg3) {
    ...F_$name
    count size sizes tags
  }
  o_$name { $name { id ... on Type_$name { $name size } } price }
}
fragment F_$name on Type_$name { $name size }
''';

void main() {
  for (final (description, options) in [
    ('default options', const <String, Object?>{}),
    (
      'all options',
      const <String, Object?>{
        'vars': {'tristate_optionals': true},
        'collections': {'mode': 'unmodifiable'},
        'data_classes': {
          'when_extensions': {'when': true, 'maybe_when': true},
          'utils': {
            'copy_with': true,
            'equals': true,
            'hash_code': true,
            'to_string': true,
          },
        },
      }
    ),
  ]) {
    test(
      'any field name compiles with $description',
      () async {
        final queries = {
          for (final name in _names)
            '$_package|lib/q_$name.graphql': _query(name),
        };
        final result = await testBuilder(
          graphqlBuilder(
            BuilderOptions({
              'schema': {'file': _schemaPath},
              ...options,
            }),
          ),
          {_schemaPath: _schema(), ...queries},
          rootPackage: _package,
          generateFor: {_schemaPath, ...queries.keys},
        );
        expect(result.succeeded, isTrue, reason: result.errors.join('\n'));

        final errors = await compileErrors(
          extractGeneratedDartSources(result.readerWriter, _package),
          [
            generatedDartAssetIdForInput(
              _package,
              _schemaPath,
              '.schema.gql.dart',
            ),
            for (final path in queries.keys)
              for (final extension in ['data', 'var', 'req'])
                generatedDartAssetIdForInput(
                  _package,
                  path,
                  '.$extension.gql.dart',
                ),
          ],
          rootPackage: _package,
        );
        expect(errors, isEmpty, reason: errors.join('\n'));
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );
  }
}
