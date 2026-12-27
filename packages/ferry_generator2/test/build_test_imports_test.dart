@TestOn('vm')

import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
import 'package:ferry_generator2/ferry_generator2.dart';
import 'package:test/test.dart';

import 'test_utils.dart';

const _package = 'ferry_generator2';

void main() {
  test('every step depends on all imported schema files', () async {
    final result = await _build({
      'lib/schema.graphql': '''
# import "./types.graphql"
type Query { item: Item! }
''',
      'lib/types.graphql': '''
# import "./scalars.graphql"
type Item { value: Int! }
''',
      'lib/scalars.graphql': 'scalar Date',
      'lib/a.graphql': 'query A { item { value } }',
      'lib/b.graphql': 'query B { item { value } }',
    });

    // The schema is parsed only once, but build_runner has to know that both
    // outputs depend on it. Otherwise it keeps stale outputs.
    for (final input in ['lib/a.graphql', 'lib/b.graphql']) {
      expect(
        result.readerWriter.testing
            .inputsTrackedFor(primaryInput: AssetId(_package, input)),
        containsAll([
          AssetId(_package, 'lib/schema.graphql'),
          AssetId(_package, 'lib/types.graphql'),
          AssetId(_package, 'lib/scalars.graphql'),
        ]),
        reason: input,
      );
    }
  });

  test(
    'files can import each other',
    () async {
      final result = await _build({
        'lib/schema.graphql': '''
type Query { human: Human! }
type Human { id: ID! pet: Pet! }
type Pet { name: String! }
''',
        'lib/human.graphql': '''
# import "./pet.graphql"
query GetHuman { human { ...HumanInfo } }
fragment PetName on Pet { name }
''',
        'lib/pet.graphql': '''
# import "./human.graphql"
# import "./pet.graphql"
fragment HumanInfo on Human { id pet { ...PetName } }
''',
      });

      final sources =
          extractGeneratedDartSources(result.readerWriter, _package);
      final outputs = [
        for (final input in ['lib/human.graphql', 'lib/pet.graphql'])
          for (final extension in [
            '.ast.gql.dart',
            '.data.gql.dart',
            '.req.gql.dart',
          ])
            generatedDartAssetIdForInput(_package, input, extension),
      ];
      expect(
        await compileErrors(sources, outputs, rootPackage: _package),
        isEmpty,
      );
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}

Future<TestBuilderResult> _build(Map<String, String> files) async {
  final result = await testBuilder(
    graphqlBuilder(
      const BuilderOptions({
        'schema': {'file': '$_package|lib/schema.graphql'},
      }),
    ),
    {
      for (final MapEntry(:key, :value) in files.entries)
        '$_package|$key': value,
    },
    rootPackage: _package,
    generateFor: {for (final path in files.keys) '$_package|$path'},
  );
  expect(result.succeeded, isTrue, reason: result.errors.join('\n'));
  return result;
}
