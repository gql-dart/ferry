import "package:gql/ast.dart";

import "schema.dart";

/// The directives of [schema] by name, including `@skip` and `@include`.
Map<String, DirectiveDefinitionNode> directiveDefinitionsOf(
  SchemaIndex schema,
) {
  final definitions = <String, DirectiveDefinitionNode>{};

  for (final definition in schema.document.definitions) {
    if (definition is DirectiveDefinitionNode) {
      definitions[definition.name.value] = definition;
    }
  }

  for (final builtIn in _builtInDirectives) {
    definitions.putIfAbsent(builtIn.name.value, () => builtIn);
  }

  return definitions;
}

final List<DirectiveDefinitionNode> _builtInDirectives = [
  DirectiveDefinitionNode(
    name: NameNode(value: "skip"),
    args: [
      InputValueDefinitionNode(
        name: NameNode(value: "if"),
        type: NamedTypeNode(name: NameNode(value: "Boolean"), isNonNull: true),
      ),
    ],
    locations: const [
      DirectiveLocation.field,
      DirectiveLocation.fragmentSpread,
      DirectiveLocation.inlineFragment,
    ],
    repeatable: false,
  ),
  DirectiveDefinitionNode(
    name: NameNode(value: "include"),
    args: [
      InputValueDefinitionNode(
        name: NameNode(value: "if"),
        type: NamedTypeNode(name: NameNode(value: "Boolean"), isNonNull: true),
      ),
    ],
    locations: const [
      DirectiveLocation.field,
      DirectiveLocation.fragmentSpread,
      DirectiveLocation.inlineFragment,
    ],
    repeatable: false,
  ),
];
