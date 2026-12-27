import "package:build/build.dart";
import "package:gql/ast.dart";

import "../utils/naming.dart";

class DocumentSource {
  final String url;
  final DocumentNode document;
  final Set<DocumentSource> imports;

  const DocumentSource({
    required this.url,
    required this.document,
    this.imports = const {},
  });

  AssetId get assetId => AssetId.resolve(Uri.parse(url));

  Iterable<DocumentSource> uniqueSources() sync* {
    yield* _walkUnique(<String>{});
  }

  Iterable<DocumentSource> _walkUnique(Set<String> visitedUrls) sync* {
    if (!visitedUrls.add(url)) return;
    yield this;
    final orderedImports = imports.toList()
      ..sort((left, right) => left.url.compareTo(right.url));
    for (final import in orderedImports) {
      yield* import._walkUnique(visitedUrls);
    }
  }

  DocumentNode get flatDocument => DocumentNode(
        definitions: <DefinitionNode>[
          for (final source in uniqueSources()) ...source.document.definitions,
        ],
      );

  Set<SourceRef> getRefs() => {
        for (final source in uniqueSources())
          for (final symbol in definitionSymbols(source.document))
            SourceRef(symbol, source.url),
      };
}

class SourceRef {
  final String symbol;
  final String url;

  const SourceRef(this.symbol, this.url);
}

/// The names of the constants for the definitions in [document], in order.
///
/// Extensions and directives can have the name of a type, so the names of type
/// system definitions get a number if they are taken.
List<String> definitionSymbols(DocumentNode document) {
  final taken = <String>{};
  return [
    for (final definition in document.definitions)
      _uniqueSymbol(identifier(definitionName(definition)), definition, taken),
  ];
}

String _uniqueSymbol(
  String name,
  DefinitionNode definition,
  Set<String> taken,
) {
  var symbol = name;
  if (definition is TypeSystemDefinitionNode) {
    for (var number = 2; taken.contains(symbol); number++) {
      symbol = "$name$number";
    }
  }
  taken.add(symbol);
  return symbol;
}

String definitionName(DefinitionNode def) {
  if (def is DirectiveDefinitionNode) return def.name.value;
  if (def is TypeDefinitionNode) return def.name.value;
  if (def is FragmentDefinitionNode) return def.name.value;
  if (def is TypeExtensionNode) return "${def.name.value}Extension";

  if (def is SchemaDefinitionNode) return "schema";
  if (def is SchemaExtensionNode) return "schemaExtension";

  if (def is OperationDefinitionNode) {
    if (def.name != null) return def.name!.value;
    if (def.type == OperationType.query) return "query";
    if (def.type == OperationType.mutation) return "mutation";
    if (def.type == OperationType.subscription) return "subscription";
  }
  throw Exception("Unknown DefinitionNode type");
}
