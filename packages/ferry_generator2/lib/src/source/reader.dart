import "package:build/build.dart";
import "package:gql/language.dart";

import "source.dart";

Set<AssetId> _getImports(
  String source,
  String sourceExtension, {
  AssetId? from,
}) {
  final imports = <Uri>{};

  final patterns = [
    RegExp(r'^#\s*import\s+"([^"]+)"', multiLine: true),
    RegExp(r"^#\s*import\s+'([^']+)'", multiLine: true),
  ];

  for (final pattern in patterns) {
    for (final match in pattern.allMatches(source)) {
      final path = match.group(1);
      if (path != null) {
        imports.add(
          Uri.parse(
            path.endsWith(sourceExtension) ? path : "$path$sourceExtension",
          ),
        );
      }
    }
  }

  return imports
      .map(
        (import) => AssetId.resolve(
          import,
          from: from,
        ),
      )
      .toSet();
}

/// Reads [rootId] (or the input of [buildStep]) and everything it imports.
///
/// Every file appears exactly once in the returned tree, below the first file
/// that reaches it. This keeps the tree finite when files import each other,
/// and small when many files share the same imports.
Future<DocumentSource> readDocument(
  BuildStep buildStep,
  String sourceExtension, [
  AssetId? rootId,
]) async {
  final visited = <AssetId>{};

  Future<DocumentSource> read(AssetId assetId) async {
    visited.add(assetId);
    final sourceString = await buildStep.readAsString(assetId);
    final url = assetId.uri.toString();
    final imports = _getImports(
      sourceString,
      sourceExtension,
      from: assetId,
    ).toList()
      ..sort((a, b) => a.uri.toString().compareTo(b.uri.toString()));

    final document = parseString(sourceString, url: url);
    final importedSources = <DocumentSource>{};
    for (final importedId in imports) {
      if (visited.contains(importedId)) continue;
      importedSources.add(await read(importedId));
    }
    return DocumentSource(
      url: url,
      document: document,
      imports: importedSources,
    );
  }

  return read(rootId ?? buildStep.inputId);
}
