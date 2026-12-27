import 'dart:io';

import 'package:path/path.dart' as p;

/// The root directory of this repository.
final String repositoryRoot =
    p.normalize(p.join(p.dirname(Platform.script.toFilePath()), '../../..'));

/// Thrown if a command that has to succeed fails.
class CommandFailure implements Exception {
  final String command;
  final String output;

  const CommandFailure(this.command, this.output);

  @override
  String toString() => '$command failed:\n$output';
}

/// Runs a command and returns what it prints.
Future<String> run(
  String executable,
  List<String> arguments, {
  required String directory,
}) async {
  final result = await Process.run(
    executable,
    arguments,
    workingDirectory: directory,
  );
  final output = '${result.stdout}${result.stderr}'.trim();
  if (result.exitCode != 0) {
    throw CommandFailure('$executable ${arguments.join(' ')}', output);
  }
  return output;
}

/// Exports the packages at the git [ref] to [directory].
///
/// Returns the path of the packages.
Future<String> exportPackages(String ref, String directory) async {
  final archive = p.join(directory, 'packages.tar');
  await run(
    'git',
    ['archive', '--output', archive, ref, 'packages', 'pubspec.yaml'],
    directory: repositoryRoot,
  );
  await run('tar', ['-xf', archive], directory: directory);
  return p.join(directory, 'packages');
}

/// A temporary package that uses the generator.
class ScratchPackage {
  static const name = 'scratch';

  final String directory;

  const ScratchPackage._(this.directory);

  /// Creates a package with the generator from [packages], which is the
  /// `packages` directory of this repository or of an export.
  ///
  /// [files] maps paths to contents. The schema is `lib/schema.graphql`.
  static Future<ScratchPackage> create({
    required String directory,
    required String packages,
    required Map<String, String> files,
    Map<String, Object?> options = const {},
  }) async {
    final package = ScratchPackage._(directory);
    await package.write({
      'pubspec.yaml': '''
name: $name
publish_to: none
environment:
  sdk: ">=3.6.0 <4.0.0"
dependencies:
  collection: ^1.17.0
  gql: ^1.0.0
  gql_exec: ^1.1.0
  gql_tristate_value: ^1.0.0
  ferry_exec:
    path: $packages/ferry_exec
dev_dependencies:
  build_runner: ^2.0.2
  ferry_generator2:
    path: $packages/ferry_generator2
''',
      // JSON is also YAML.
      'build.yaml': '''
targets:
  \$default:
    sources: ["\$package\$", "lib/**"]
    builders:
      ferry_generator2|graphql_builder:
        options: ${_toYaml({
            'schema': {'file': '$name|lib/schema.graphql'},
            ...options,
          })}
''',
      ...files,
    });
    await package.dart(['pub', 'get']);
    return package;
  }

  Future<void> write(Map<String, String> files) async {
    for (final MapEntry(key: path, value: content) in files.entries) {
      final file = File(p.join(directory, path));
      await file.parent.create(recursive: true);
      await file.writeAsString(content);
    }
  }

  Future<String> dart(List<String> arguments) =>
      run('dart', arguments, directory: directory);

  Future<void> build() => dart(['run', 'build_runner', 'build']);
}

String _toYaml(Object? value) => switch (value) {
      Map() => '{${[
          for (final MapEntry(:key, :value) in value.entries)
            '$key: ${_toYaml(value)}',
        ].join(', ')}}',
      String() => '"$value"',
      _ => '$value',
    };
