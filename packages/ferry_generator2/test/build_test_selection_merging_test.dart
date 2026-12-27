@TestOn('vm')

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:ferry_generator2/ferry_generator2.dart';
import 'package:test/test.dart';

import 'test_utils.dart';

const _package = 'ferry_generator2';
const _schemaPath = '$_package|lib/schema.graphql';
const _queryPath = '$_package|lib/queries.graphql';

const _schema = '''
interface Named { name: String }
interface Pet implements Named { name: String owner: Person! home: Place }
interface Swimmer { depth: Int! owner: Person! }
type Dog implements Named & Pet { name: String! owner: Person! home: Place! }
type Duck implements Named & Pet & Swimmer {
  name: String owner: Person! home: Place depth: Int!
}
type Fish implements Swimmer { depth: Int! owner: Person! }
type Person implements Named { name: String pets: [Pet!]! best: Pet }
type Place { id: ID! title: String! }
union Thing = Dog | Duck | Fish | Place
type Query { pet: Pet! thing: Thing! person: Person! named: Named! }
''';

/// Queries whose selections overlap in ways that affect the class hierarchy.
const _queries = {
  'a branch refines a reused fragment': '''
query Q { pet { ...PetInfo ... on Dog { owner { best { name } } } } }
fragment PetInfo on Pet { owner { ...PersonInfo } }
fragment PersonInfo on Person { name }
''',
  'two fragments refine the same field': '''
query Q { pet { ...A ...B home { id } } }
fragment A on Pet { home { title } ... on Dog { owner { name } } }
fragment B on Pet { owner { pets { name } } ... on Duck { home { id title } } }
''',
  'a branch refines a polymorphic selection': '''
query Q {
  person {
    best { owner { name } ... on Dog { home { id } } }
  }
  named {
    ... on Person { best { name ... on Dog { home { id } } } }
    ... on Named { ... on Person { best { ... on Swimmer { depth } ... on Dog { home { title } } } } }
  }
}
''',
  'type conditions overlap partially': '''
query Q { thing { ... on Pet { home { id } } ... on Swimmer { depth } } }
''',
  'a fragment has a branch for the enclosing type': '''
query Q { person { ...PersonName pets { ...PetName } } }
fragment PersonName on Named { name ... on Person { best { name } } }
fragment PetName on Named { name ... on Person { best { name } } ... on Pet { home { id } } }
''',
  'a field is conditional in the fragment only': r'''
query Q($a: Boolean!) { pet { name @include(if: $a) ...PetName } }
fragment PetName on Pet { name owner { name } }
''',
  'a fragment field is included more often elsewhere': r'''
query Q($a: Boolean!) { pet { ...PetHome home { id } ... on Dog { owner { name } } } }
fragment PetHome on Pet { home @include(if: $a) { title } owner @skip(if: $a) { best { name } } }
''',
};

const _dataClassConfigs = {
  'default options': <String, Object?>{},
  'all options': <String, Object?>{
    'when_extensions': {'when': true, 'maybe_when': true},
    'utils': {
      'copy_with': true,
      'equals': true,
      'hash_code': true,
      'to_string': true,
    },
  },
  'reuse_fragments: false': <String, Object?>{
    'reuse_fragments': false,
    'utils': {'copy_with': true, 'equals': true},
  },
};

void main() {
  for (final MapEntry(key: configName, value: dataClasses)
      in _dataClassConfigs.entries) {
    test('overlapping selections compile with $configName', () async {
      final outputs = <String>[];
      final sources = await _build(
        dataClasses,
        {
          for (final (index, query) in _queries.values.indexed)
            '$_package|lib/q$index.graphql': query,
        },
        outputs,
      );
      expect(
        await compileErrors(sources, outputs, rootPackage: _package),
        isEmpty,
      );
    });
  }

  test('reuse_fragments: false generates a class for each spread', () async {
    final sources = await _build(const {
      'reuse_fragments': false,
    }, {
      _queryPath: '''
query Q { person { best { ...PetName } } }
fragment PetName on Pet { name }
''',
    });
    expect(
      _dataSource(sources),
      contains('class GQData_person_best implements GPetName'),
    );
  });

  test('a branch is added for types that match several conditions', () async {
    final sources = await _build(const {}, {
      _queryPath: '''
query Q { thing { ... on Pet { home { id } } ... on Swimmer { depth } } }
''',
    });
    final source = _dataSource(sources);
    expect(source, contains('class GQData_thing__asPet '));
    expect(source, contains('class GQData_thing__asSwimmer '));
    // Only ducks are both.
    expect(source, contains('class GQData_thing__asDuck '));
    expect(source, isNot(contains('GQData_thing__asDog')));
    expect(source, isNot(contains('GQData_thing__asFish')));
  });

  test('a nested condition on the outer type stays in its branch', () async {
    final sources = await _build(const {}, {
      _queryPath: '''
query Q { pet { ... on Swimmer { ... on Pet { name } } } }
''',
    });
    final source = _dataSource(sources);
    final classWithName = RegExp(
      r'class (\w+)[^{]*\{(?:(?!\n\}).)*final String\? name;',
      dotAll: true,
    );
    expect(
      classWithName.allMatches(source).map((match) => match.group(1)),
      ['GQData_pet__asSwimmer'],
    );
    expect(source, isNot(contains('GQData_pet__asDuck')));
  });

  test('conflicting fields from different fragments fail', () async {
    final result = await _run(const {}, {
      _queryPath: '''
query Q { person { ...A ...B } }
fragment A on Person { value: name }
fragment B on Person { value: best { name } }
''',
    });
    expect(result.succeeded, isFalse);
    expect(
      result.errors.join('\n'),
      contains('Conflicting fields for response key value on Person'),
    );
  });
}

String _dataSource(Map<String, String> sources) => readGeneratedDartSource(
      sources,
      generatedDartAssetIdForInput(_package, _queryPath, '.data.gql.dart'),
    );

Future<TestBuilderResult> _run(
  Map<String, Object?> dataClasses,
  Map<String, String> queries,
) =>
    testBuilder(
      graphqlBuilder(
        BuilderOptions({
          'schema': {'file': _schemaPath},
          'data_classes': dataClasses,
        }),
      ),
      {_schemaPath: _schema, ...queries},
      rootPackage: _package,
      generateFor: {_schemaPath, ...queries.keys},
    );

Future<Map<String, String>> _build(
  Map<String, Object?> dataClasses,
  Map<String, String> queries, [
  List<String>? dataOutputs,
]) async {
  final result = await _run(dataClasses, queries);
  expect(result.succeeded, isTrue, reason: result.errors.join('\n'));
  dataOutputs?.addAll([
    for (final path in queries.keys)
      generatedDartAssetIdForInput(_package, path, '.data.gql.dart'),
  ]);
  return extractGeneratedDartSources(result.readerWriter, _package);
}
