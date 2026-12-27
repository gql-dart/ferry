@TestOn('vm')

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:ferry_generator2/ferry_generator2.dart';
import 'package:test/test.dart';
import 'test_utils.dart';

const _package = 'ferry_generator2';
const _schemaPath = '$_package|lib/schema.graphql';
const _queryPath = '$_package|lib/queries.graphql';
const _queryInputPath = 'lib/queries.graphql';
const _dataExtension = '.data.gql.dart';

const _schema = r'''
schema {
  query: Query
}

type Result {
  result: String
  child: Result!
}

type Query {
  result: Result!
  child: Result!
}
''';

const _query = r'''
query ResultQuery {
  result {
    result
  }
}
''';

void main() {
  test('prefixes local vars to avoid result field collisions', () async {
    final assets = <String, String>{
      _schemaPath: _schema,
      _queryPath: _query,
    };

    final builder = graphqlBuilder(
      BuilderOptions({
        'schema': {
          'file': _schemaPath,
        },
      }),
    );

    final result = await testBuilder(
      builder,
      assets,
      rootPackage: _package,
      generateFor: {_queryPath},
    );

    expect(result.succeeded, isTrue);
    final sources = extractGeneratedDartSources(result.readerWriter, _package);
    final data = readGeneratedDartSource(
      sources,
      generatedDartAssetIdForInput(
        _package,
        _queryInputPath,
        _dataExtension,
      ),
    );
    expect(data, contains(r'final _$result ='));
    expect(data, contains(r'final _$resultValue = this.result;'));
  });

  test('schema extensions get their own constants', () async {
    final result = await testBuilder(
      graphqlBuilder(
        const BuilderOptions({
          'schema': {'file': _schemaPath},
        }),
      ),
      {
        _schemaPath: '''
extend schema @Result
directive @Result on SCHEMA
$_schema
extend type Result { extra: Int }
extend type Result { more: Int }
type ResultExtension { id: ID }
''',
        _queryPath: 'query Q { result { result extra more } }',
      },
      rootPackage: _package,
      generateFor: {_schemaPath, _queryPath},
    );
    expect(result.succeeded, isTrue, reason: result.errors.join('\n'));
    final sources = extractGeneratedDartSources(result.readerWriter, _package);
    expect(
      await compileErrors(
        sources,
        [
          for (final extension in ['ast', 'schema'])
            generatedDartAssetIdForInput(
              _package,
              _schemaPath,
              '.$extension.gql.dart',
            ),
          generatedDartAssetIdForInput(_package, _queryPath, _dataExtension),
        ],
        rootPackage: _package,
      ),
      isEmpty,
    );
  });

  group('definitions that lead to the same class name fail', () {
    for (final (description, query, className) in const [
      (
        'operation and fragment',
        '''
query Info { result { ...Info } }
fragment Info on Result { result }
''',
        'GInfoData',
      ),
      (
        'nested field and field with an underscore',
        '''
query Q { a: result { b: child { result } } a_b: child { other: result } }
''',
        'GQData_a_b',
      ),
      (
        'the same in a fragment',
        '''
fragment F on Query { a: result { b: child { result } } a_b: child { other: result } }
''',
        'GFData_a_b',
      ),
    ]) {
      test(description, () async {
        final result = await _build(query);
        expect(result.succeeded, isFalse);
        expect(
          result.errors.join('\n'),
          contains('Several definitions generate the class $className.'),
        );
      });
    }

    test('unless they can share the class', () async {
      final result = await _build('''
query Q { a: result { b: child { result } } a_b: child { result } }
''');
      expect(result.succeeded, isTrue, reason: result.errors.join('\n'));
    });
  });
}

Future<TestBuilderResult> _build(String query) => testBuilder(
      graphqlBuilder(
        const BuilderOptions({
          'schema': {'file': _schemaPath},
        }),
      ),
      {_schemaPath: _schema, _queryPath: query},
      rootPackage: _package,
      generateFor: {_queryPath},
    );
