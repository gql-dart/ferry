// Measures code generation and the generated code. See README.md.
import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:path/path.dart' as p;

import 'src/scratch_package.dart';

const _utils = {
  'data_classes': {
    'utils': {
      'copy_with': true,
      'equals': true,
      'hash_code': true,
      'to_string': true,
    },
  },
};

const _runs = 5;

Future<void> main(List<String> arguments) async {
  final parser = ArgParser()
    ..addOption('baseline', help: 'A git ref to compare the generator with.')
    ..addFlag('help', negatable: false);
  final options = parser.parse(arguments);
  if (options.flag('help')) {
    print(parser.usage);
    return;
  }
  final baseline = options.option('baseline');

  final directory = await Directory.systemTemp.createTemp('ferry_benchmark_');
  try {
    final variants = {
      if (baseline != null)
        baseline: await exportPackages(baseline, directory.path),
      'working tree': p.join(repositoryRoot, 'packages'),
    };
    print('Preparing');
    final packages = <(String, String), ScratchPackage>{};
    for (final MapEntry(key: project, value: files) in _projects().entries) {
      await Future.wait([
        for (final (index, MapEntry(key: variant, value: path))
            in variants.entries.indexed)
          () async {
            final package = await ScratchPackage.create(
              directory: p.join(directory.path, '$project$index'),
              packages: path,
              files: files,
              options: _utils,
            );
            // Compiles the builders, so that it is not measured below.
            await package.build();
            packages[(project, variant)] = package;
          }(),
      ]);
    }
    await _measureGeneration(packages, variants.keys.toList());
    await _measureGeneratedCode(packages, variants.keys.toList());
  } finally {
    await directory.delete(recursive: true);
  }
}

Future<void> _measureGeneration(
  Map<(String, String), ScratchPackage> packages,
  List<String> variants,
) async {
  final times = <(String, String), List<double>>{};
  for (var run = 0; run < _runs; run++) {
    // Change the order, so that slow phases of the computer affect all.
    for (final variant in run.isEven ? variants : variants.reversed) {
      for (final (project, label) in _generationProjects) {
        final package = packages[(project, variant)]!;
        for (final (file, change) in [
          ('lib/schema.graphql', 'all files'),
          ('lib/q0.graphql', 'one file'),
        ]) {
          File(p.join(package.directory, file))
              .writeAsStringSync('# $run\n', mode: FileMode.append);
          final stopwatch = Stopwatch()..start();
          await package.build();
          times.putIfAbsent(('$label, $change', variant), () => []).add(
              stopwatch.elapsedMilliseconds.toDouble());
        }
      }
    }
  }
  _printTable('Code generation in ms', times, variants);

  final sizes = <(String, String), List<double>>{};
  for (final (project, label) in _generationProjects) {
    for (final variant in variants) {
      final generated = Directory(
        p.join(packages[(project, variant)]!.directory, 'lib/__generated__'),
      );
      final size = generated
          .listSync()
          .whereType<File>()
          .fold(0, (sum, file) => sum + file.lengthSync());
      sizes[(label, variant)] = [size / 1024];
    }
  }
  _printTable('Generated code in KB', sizes, variants);
}

Future<void> _measureGeneratedCode(
  Map<(String, String), ScratchPackage> packages,
  List<String> variants,
) async {
  for (final variant in variants) {
    await packages[('runtime', variant)]!
        .dart(['compile', 'exe', 'bin/benchmark.dart', '-o', 'benchmark']);
  }
  final times = <(String, String), List<double>>{};
  for (var round = 0; round < _runs; round++) {
    for (final variant in round.isEven ? variants : variants.reversed) {
      final directory = packages[('runtime', variant)]!.directory;
      final output = await run(
        p.join(directory, 'benchmark'),
        const [],
        directory: directory,
      );
      for (final MapEntry(:key, :value)
          in (jsonDecode(output) as Map<String, dynamic>).entries) {
        times.putIfAbsent((key, variant), () => []).add(value as double);
      }
    }
  }
  _printTable(
    'Generated code in µs per 1000 objects, compiled ahead of time',
    times,
    variants,
  );
}

/// Prints the median values of every row and variant.
void _printTable(
  String title,
  Map<(String, String), List<double>> values,
  List<String> variants,
) {
  final rows = {for (final (row, _) in values.keys) row};
  print('\n${title.padRight(62)}${[
    for (final variant in variants) variant.padLeft(14),
    if (variants.length == 2) 'change'.padLeft(9),
  ].join()}');
  for (final row in rows) {
    final medians = [
      for (final variant in variants) _median(values[(row, variant)]!),
    ];
    final change = (medians.last / medians.first - 1) * 100;
    print('${row.padRight(62)}${[
      for (final median in medians) median.toStringAsFixed(0).padLeft(14),
      if (medians.length == 2)
        '${change >= 0 ? '+' : ''}${change.toStringAsFixed(0)}%'.padLeft(9),
    ].join()}');
  }
}

double _median(List<double> values) =>
    (values.toList()..sort())[values.length ~/ 2];

const _generationProjects = [
  ('typical', '200 typical queries'),
  ('polymorphic', '60 queries with 60 type conditions'),
];

/// The files of the measured projects by name.
Map<String, Map<String, String>> _projects() => {
      'typical': {
        'lib/schema.graphql': _largeSchema(),
        for (var i = 0; i < 200; i++) 'lib/q$i.graphql': _typicalQuery(i),
      },
      'polymorphic': {
        'lib/schema.graphql': _largeSchema(),
        for (var i = 0; i < 60; i++) 'lib/q$i.graphql': _polymorphicQuery(i),
      },
      'runtime': {
        'lib/schema.graphql': _runtimeSchema,
        for (final MapEntry(key: name, value: (_, query))
            in _runtimeQueries.entries)
          'lib/${name.toLowerCase()}.graphql': query,
        'bin/benchmark.dart': _runtimeScript(),
      },
    };

const _typeCount = 300;

String _largeSchema() => '''
interface Node { id: ID! }
interface Owned { id: ID! owner: Node! items: [Node!]! }
${[
      for (var i = 0; i < _typeCount; i++)
        '''
type T$i implements Node${i.isOdd ? ' & Owned' : ''} {
  id: ID! f$i: String! n: Int d: Float! owner: Node! items: [Node!]!
  next: T${(i + 1) % _typeCount}!
}''',
    ].join('\n')}
type Query { node: Node! ${[
      for (var i = 0; i < _typeCount; i++) 't$i: T$i!',
    ].join(' ')} }
''';

String _typicalQuery(int i) => '''
query Q$i(\$details: Boolean!) {
  t$i {
    ...F$i
    next { id f${i + 1} n next { id d f${i + 2} } }
    owner { id ... on T1 { f1 } ... on T2 { f2 } }
    items { id }
    n @include(if: \$details)
  }
}
fragment F$i on T$i { id f$i d }
''';

String _polymorphicQuery(int i) => '''
query Q$i {
  node {
    id
    ... on Owned { owner { id } items { ...F$i } }
    ${[
      for (var type = i; type < i + 120; type += 2)
        '... on T$type { f$type owner { id ... on T1 { f1 } } }',
    ].join('\n    ')}
  }
}
fragment F$i on Node { id ... on Owned { owner { ... on T1 { f1 } } } }
''';

const _runtimeSchema = '''
interface Character { id: ID! name: String! friends: [Character!]! }
type Human implements Character {
  id: ID! name: String! friends: [Character!]! planet: String
}
type Droid implements Character {
  id: ID! name: String! friends: [Character!]! function: String
}
type Query { heroes: [Character!]! humans: [Human!]! }
''';

/// Descriptions and queries by operation name.
final _runtimeQueries = {
  'Plain': ('object type', 'query Plain { humans { id name planet } }'),
  'Conditions': (
    'type conditions',
    '''
query Conditions {
  heroes { id name ... on Human { planet } ... on Droid { function } }
}
''',
  ),
  'Conditional': (
    'skippable fragment',
    '''
query Conditional(\$details: Boolean!) {
  heroes { id ...Details @include(if: \$details) }
}
fragment Details on Character { name }
''',
  ),
  for (final depth in [1, 2, 3])
    'Refined$depth': (
      'type condition refines $depth nested level${depth == 1 ? '' : 's'}',
      'query Refined$depth { heroes { ${_refinedSelection(depth)} } }',
    ),
};

String _refinedSelection(int depth) {
  if (depth == 0) return 'id';
  final nested = _refinedSelection(depth - 1);
  return 'id friends { $nested } ... on Human { friends { name $nested } }';
}

String _runtimeScript() => '''
import 'dart:convert';

${[
      for (final name in _runtimeQueries.keys)
        "import 'package:scratch/__generated__/${name.toLowerCase()}.data.gql.dart';",
    ].join('\n')}

Map<String, dynamic> character(int index, {int friends = 0, bool human = false}) => {
      '__typename': human || index.isEven ? 'Human' : 'Droid',
      'id': '\$index',
      'name': 'name \$index',
      if (human || index.isEven) 'planet': 'Earth' else 'function': 'any',
      'friends': [
        if (friends > 0) character(index, friends: friends - 1, human: human),
      ],
    };

final results = <String, double>{};
var sink = 0;

double measure(int Function() action) {
  final stopwatch = Stopwatch()..start();
  while (stopwatch.elapsedMilliseconds < 50) {
    sink += action();
  }
  stopwatch.reset();
  var count = 0;
  while (stopwatch.elapsedMilliseconds < 150) {
    sink += action();
    count++;
  }
  return stopwatch.elapsedMicroseconds / count;
}

void benchmark<T extends Object>(
  String name,
  T Function(Map<String, dynamic>) parse,
  Map<String, dynamic> Function(T) toJson, {
  int friends = 0,
}) {
  final characters = [
    for (var i = 0; i < 1000; i++)
      character(i, friends: friends, human: friends > 0 || name == 'object type'),
  ];
  final response = <String, dynamic>{
    '__typename': 'Query',
    'heroes': characters,
    'humans': characters,
  };
  final data = parse(response);
  final same = parse(response);
  results['\$name: fromJson'] = measure(() => identityHashCode(parse(response)));
  results['\$name: toJson'] = measure(() => toJson(data).length);
  results['\$name: =='] = measure(() => data == same ? 1 : 0);
  results['\$name: hashCode'] = measure(() => data.hashCode);
}

void main() {
${[
      for (final MapEntry(key: name, value: (description, _))
          in _runtimeQueries.entries)
        "  benchmark('$description', G${name}Data.fromJson, "
            '(data) => data.toJson(), '
            "friends: ${name.startsWith('Refined') ? name.substring(7) : 0});",
    ].join('\n')}
  // Uses the results, so that the compiler cannot remove the measured code.
  if (sink == 42) results['sink'] = 42;
  print(jsonEncode(results));
}
''';
