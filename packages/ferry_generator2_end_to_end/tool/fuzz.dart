// Checks the generator with random queries. See README.md.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:args/args.dart';
import 'package:gql/language.dart';
import 'package:path/path.dart' as p;

import 'src/random_query.dart';
import 'src/scratch_package.dart';

const _responsesPerQuery = 6;

const _configs = <String, Map<String, Object?>>{
  'default': {},
  'all utils': {
    'collections': {'mode': 'unmodifiable'},
    'data_classes': {
      'when_extensions': {'when': true, 'maybe_when': true},
      'utils': _utils,
    },
  },
  'without fragment reuse': {
    'data_classes': {'reuse_fragments': false, 'utils': _utils},
  },
};

const _utils = {
  'copy_with': true,
  'equals': true,
  'hash_code': true,
  'to_string': true,
};

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption('seed', help: 'Repeats an earlier run. Random by default.')
    ..addOption('queries', defaultsTo: '100', help: 'Queries per config.')
    ..addOption('ref', help: 'Checks the generator of a git ref.')
    ..addFlag('help', negatable: false);
  final options = parser.parse(arguments);
  if (options.flag('help')) {
    print(parser.usage);
    return;
  }
  final seed =
      int.parse(options.option('seed') ?? '${Random().nextInt(1000000)}');
  final queryCount = int.parse(options.option('queries')!);
  final ref = options.option('ref');

  final directory = await Directory.systemTemp.createTemp('ferry_fuzz_');
  final packages = ref == null
      ? p.join(repositoryRoot, 'packages')
      : await exportPackages(ref, directory.path);

  print(
      'Seed $seed, $queryCount queries for each of ${_configs.length} configs');
  final results = await Future.wait([
    for (final (index, MapEntry(key: name, value: options))
        in _configs.entries.indexed)
      _check(
        directory: p.join(directory.path, 'config$index'),
        packages: packages,
        options: options,
        random: Random(seed + index),
        queryCount: queryCount,
      ).then((problems) => (name, problems)),
  ]);

  var failed = false;
  for (final (name, problems) in results) {
    print('$name: ${problems ?? 'ok'}');
    failed |= problems != null;
  }
  if (failed) {
    print('Failed. The packages are in ${directory.path}');
    print('Repeat with --seed=$seed --queries=$queryCount');
    exitCode = 1;
  } else {
    await directory.delete(recursive: true);
  }
}

/// Returns a description of the problems, or null if there are none.
Future<String?> _check({
  required String directory,
  required String packages,
  required Map<String, Object?> options,
  required Random random,
  required int queryCount,
}) async {
  final schema = QuerySchema(fuzzSchema);
  final queries = [
    for (var i = 0; i < queryCount; i++) RandomQuery('Q$i', schema, random),
  ];
  final hasUtils = (options['data_classes'] as Map?)?['utils'] != null;

  final package = await ScratchPackage.create(
    directory: directory,
    packages: packages,
    options: options,
    files: {
      'lib/schema.graphql': fuzzSchema,
      for (final query in queries) ..._sources(query, random),
      'responses.json': jsonEncode([
        for (final query in queries)
          for (var i = 0; i < _responsesPerQuery; i++)
            [query.name, query.randomResponse(schema, random)],
      ]),
      'bin/check.dart': _checkScript(queries, hasUtils: hasUtils),
    },
  );
  try {
    await package.build();
    await package.dart(['analyze', '--no-fatal-warnings', 'lib', 'bin']);
    await package.dart(['run', 'bin/check.dart']);
    return null;
  } on CommandFailure catch (failure) {
    return failure.toString();
  }
}

/// The files for [query]. The fragments are sometimes in a file of their own.
Map<String, String> _sources(RandomQuery query, Random random) {
  final file = query.name.toLowerCase();
  final operation = printNode(query.operation);
  final fragments = query.fragments.values.map(printNode).join('\n\n');
  if (fragments.isEmpty || random.nextBool()) {
    return {'lib/$file.graphql': '$operation\n\n$fragments\n'};
  }
  return {
    'lib/$file.graphql': '# import "./${file}_fragments.graphql"\n$operation\n',
    'lib/${file}_fragments.graphql': '$fragments\n',
  };
}

String _checkScript(List<RandomQuery> queries, {required bool hasUtils}) => '''
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
${[
      for (final query in queries)
        "import 'package:scratch/__generated__/${query.name.toLowerCase()}.data.gql.dart';",
    ].join('\n')}

final parsers = <String, Function>{
${[
      for (final query in queries)
        "  '${query.name}': G${query.name}Data.fromJson,",
    ].join('\n')}
};

/// Skipped fields are null in Dart, so null and missing are the same here.
Object? withoutNulls(Object? value) => switch (value) {
      Map() => {
          for (final entry in value.entries)
            if (entry.value != null) entry.key: withoutNulls(entry.value),
        },
      List() => [for (final item in value) withoutNulls(item)],
      _ => value,
    };

String? check(Function parse, Map<String, dynamic> response) {
  final dynamic data = parse(response);
  final json = data.toJson() as Map<String, dynamic>;
  if (!const DeepCollectionEquality()
      .equals(withoutNulls(json), withoutNulls(response))) {
    return 'toJson returned \${jsonEncode(json)}';
  }
  final dynamic again = parse(jsonDecode(jsonEncode(json)));
${hasUtils ? '''
  if (again != data) return 'not equal after a round trip';
  if (again.hashCode != data.hashCode) return 'different hash codes';
  if (data.copyWith() != data) return 'copyWith changed something';
''' : '''
  if (again.toString().isEmpty) return 'no string';
'''}  return null;
}

void main() {
  final responses =
      jsonDecode(File('responses.json').readAsStringSync()) as List;
  for (final [String name, Map<String, dynamic> response]
      in responses.cast<List>()) {
    String? problem;
    try {
      problem = check(parsers[name]!, response);
    } catch (error, stackTrace) {
      problem = '\$error\\n\$stackTrace';
    }
    if (problem == null) continue;
    print('\$name: \$problem\\nResponse: \${jsonEncode(response)}');
    exitCode = 1;
  }
}
''';
