import "package:gql/ast.dart";

import "../source/source.dart";

DocumentSource addTypenamesToSource(DocumentSource source) => DocumentSource(
      url: source.url,
      document: addTypenames(source.document),
      imports: source.imports.map(addTypenamesToSource).toSet(),
    );

DocumentNode addTypenames(DocumentNode document) => DocumentNode(
      definitions: document.definitions.map(_addTypenameDefinition).toList(),
    );

DefinitionNode _addTypenameDefinition(DefinitionNode definition) {
  if (definition is OperationDefinitionNode) {
    return OperationDefinitionNode(
      type: definition.type,
      name: definition.name,
      variableDefinitions: definition.variableDefinitions,
      directives: definition.directives,
      selectionSet: _addTypenameSelectionSet(
        definition.selectionSet,
        includeTypename: definition.type != OperationType.subscription,
      ),
    );
  }

  if (definition is FragmentDefinitionNode) {
    return FragmentDefinitionNode(
      name: definition.name,
      typeCondition: definition.typeCondition,
      directives: definition.directives,
      selectionSet: _addTypenameSelectionSet(definition.selectionSet),
    );
  }

  return definition;
}

SelectionSetNode _addTypenameSelectionSet(
  SelectionSetNode selectionSet, {
  bool includeTypename = true,
}) {
  final selections =
      selectionSet.selections.map(_addTypenameSelection).toList();
  if (includeTypename && !selections.any(isPlainTypename)) {
    selections.add(
      FieldNode(
        name: NameNode(value: "__typename"),
      ),
    );
  }
  return SelectionSetNode(selections: selections);
}

SelectionNode _addTypenameSelection(SelectionNode selection) {
  if (selection is FieldNode) {
    if (selection.selectionSet == null) return selection;
    return FieldNode(
      alias: selection.alias,
      name: selection.name,
      arguments: selection.arguments,
      directives: selection.directives,
      selectionSet: _addTypenameSelectionSet(selection.selectionSet!),
    );
  }

  if (selection is InlineFragmentNode) {
    return InlineFragmentNode(
      typeCondition: selection.typeCondition,
      directives: selection.directives,
      selectionSet: _addTypenameSelectionSet(selection.selectionSet),
    );
  }

  return selection;
}

/// Whether [selection] always returns the type name as `__typename`.
bool isPlainTypename(SelectionNode selection) =>
    selection is FieldNode &&
    selection.name.value == "__typename" &&
    (selection.alias == null || selection.alias!.value == "__typename") &&
    selection.directives.isEmpty;
