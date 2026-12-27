import 'dart:math';

import 'package:gql/ast.dart';
import 'package:gql/language.dart';

/// Interfaces that overlap partially, covariant field types, and fields with a
/// different nullability in the interface and the type.
const fuzzSchema = '''
schema { query: Query }

interface Node { id: ID! tag: String }

interface Being implements Node {
  id: ID!
  tag: String
  name: String
  friend: Being!
  pals: [Being!]!
  home: Place
}

interface Walker { legs: Int! friend: Being! home: Place }

type Human implements Node & Being & Walker {
  id: ID!
  tag: String!
  name: String!
  friend: Human!
  pals: [Being!]!
  home: Place!
  legs: Int!
  height: Float!
}

type Droid implements Node & Being {
  id: ID!
  tag: String
  name: String
  friend: Being!
  pals: [Being!]!
  home: Place
  function: String!
}

type Cat implements Node & Being & Walker {
  id: ID!
  tag: String
  name: String!
  friend: Being!
  pals: [Being!]!
  home: Place
  legs: Int!
}

type Place implements Node {
  id: ID!
  tag: String
  title: String!
  owner: Being
  any: Thing!
}

union Thing = Human | Droid | Place

type Query {
  being: Being!
  node: Node!
  thing: Thing!
  things: [Thing!]!
  human: Human!
  walker: Walker!
  place: Place
}
''';

/// The parts of a schema that are needed to write and execute queries.
class QuerySchema {
  final Map<String, Map<String, TypeNode>> fields = {};
  final Map<String, Set<String>> possibleTypes = {};

  QuerySchema(String source) {
    for (final definition in parseString(source).definitions) {
      switch (definition) {
        case ObjectTypeDefinitionNode(:final name, :final interfaces):
          _addFields(name.value, definition.fields);
          for (final type in [
            name.value,
            for (final interface in interfaces) interface.name.value,
          ]) {
            possibleTypes.putIfAbsent(type, () => {}).add(name.value);
          }
        case InterfaceTypeDefinitionNode(:final name):
          _addFields(name.value, definition.fields);
        case UnionTypeDefinitionNode(:final name, :final types):
          _addFields(name.value, const []);
          possibleTypes[name.value] = {for (final t in types) t.name.value};
      }
    }
  }

  void _addFields(String type, List<FieldDefinitionNode> definitions) =>
      fields[type] = {
        for (final field in definitions) field.name.value: field.type,
      };

  bool isComposite(TypeNode type) => fields.containsKey(namedType(type));

  /// Whether an object can have both types.
  bool overlaps(String a, String b) =>
      possibleTypes[a]!.any(possibleTypes[b]!.contains);

  /// The types that a selection on [type] can have as type condition.
  List<String> conditionsFor(String type) => [
        for (final other in fields.keys)
          if (other != 'Query' && overlaps(other, type)) other,
      ];
}

String namedType(TypeNode type) => switch (type) {
      ListTypeNode(:final type) => namedType(type),
      NamedTypeNode(:final name) => name.value,
      _ => throw ArgumentError.value(type),
    };

/// A random query and the fragments it uses.
class RandomQuery {
  /// The variables that `@include` and `@skip` use.
  static const variables = ['a', 'b'];

  final String name;
  final OperationDefinitionNode operation;
  final Map<String, FragmentDefinitionNode> fragments;

  const RandomQuery._(this.name, this.operation, this.fragments);

  factory RandomQuery(String name, QuerySchema schema, Random random) {
    final writer = _QueryWriter(schema, random);
    for (var i = random.nextInt(5); i > 0; i--) {
      final types = schema.conditionsFor('Node') + ['Thing', 'Walker'];
      final type = types[random.nextInt(types.length)];
      final fragment = FragmentDefinitionNode(
        name: NameNode(value: '${name}F$i'),
        typeCondition: TypeConditionNode(on: _typeNode(type)),
        selectionSet: writer.selectionSet(type, depth: 2, maxLength: 3),
      );
      writer.fragments[fragment.name.value] = fragment;
    }
    final selectionSet = writer.selectionSet('Query', depth: 4, maxLength: 4);

    final used = <String, FragmentDefinitionNode>{};
    final usedVariables = <String>{};
    void visit(SelectionSetNode? selectionSet) {
      for (final selection in selectionSet?.selections ?? <SelectionNode>[]) {
        for (final directive in directivesOf(selection)) {
          final value = directive.arguments.single.value as VariableNode;
          usedVariables.add(value.name.value);
        }
        switch (selection) {
          case FieldNode(:final selectionSet):
            visit(selectionSet);
          case InlineFragmentNode(:final selectionSet):
            visit(selectionSet);
          case FragmentSpreadNode(:final name):
            if (used.containsKey(name.value)) continue;
            final fragment = writer.fragments[name.value]!;
            used[name.value] = fragment;
            visit(fragment.selectionSet);
        }
      }
    }

    visit(selectionSet);
    return RandomQuery._(
      name,
      OperationDefinitionNode(
        type: OperationType.query,
        name: NameNode(value: name),
        variableDefinitions: [
          for (final variable in variables)
            if (usedVariables.contains(variable))
              VariableDefinitionNode(
                variable: VariableNode(name: NameNode(value: variable)),
                type: NamedTypeNode(
                  name: const NameNode(value: 'Boolean'),
                  isNonNull: true,
                ),
                // The printer needs a node even without a default.
                defaultValue: const DefaultValueNode(value: null),
              ),
        ],
        selectionSet: selectionSet,
      ),
      used,
    );
  }

  /// A response that a server could return for this query.
  Map<String, Object?> randomResponse(QuerySchema schema, Random random) {
    final values = {for (final name in variables) name: random.nextBool()};
    return _Server(schema, random, fragments, values)
        .object([operation.selectionSet], 'Query');
  }
}

List<DirectiveNode> directivesOf(SelectionNode selection) =>
    switch (selection) {
      FieldNode(:final directives) => directives,
      InlineFragmentNode(:final directives) => directives,
      FragmentSpreadNode(:final directives) => directives,
      _ => throw ArgumentError.value(selection),
    };

NamedTypeNode _typeNode(String name) =>
    NamedTypeNode(name: NameNode(value: name));

class _QueryWriter {
  final QuerySchema schema;
  final Random random;
  final Map<String, FragmentDefinitionNode> fragments = {};

  _QueryWriter(this.schema, this.random);

  T _pick<T>(List<T> values) => values[random.nextInt(values.length)];

  SelectionSetNode selectionSet(
    String type, {
    required int depth,
    required int maxLength,
  }) {
    final selections = [
      for (var i = random.nextInt(maxLength); i >= 0; i--)
        _selection(type, depth),
    ].nonNulls.toList();
    return SelectionSetNode(
      selections: selections.isEmpty
          ? const [FieldNode(name: NameNode(value: '__typename'))]
          : selections,
    );
  }

  SelectionNode? _selection(String type, int depth) {
    final kind = random.nextDouble();
    if (kind < 0.55) return _field(type, depth);
    if (kind < 0.8 && type != 'Query') {
      final condition = _pick(schema.conditionsFor(type));
      return InlineFragmentNode(
        typeCondition: TypeConditionNode(on: _typeNode(condition)),
        directives: _directives(),
        selectionSet: selectionSet(condition, depth: depth - 1, maxLength: 4),
      );
    }
    final applicable = [
      for (final MapEntry(:key, :value) in fragments.entries)
        if (schema.overlaps(value.typeCondition.on.name.value, type)) key,
    ];
    if (applicable.isEmpty) return null;
    return FragmentSpreadNode(
      name: NameNode(value: _pick(applicable)),
      directives: _directives(),
    );
  }

  FieldNode? _field(String type, int depth) {
    final candidates = [
      for (final entry in schema.fields[type]!.entries)
        if (depth > 0 || !schema.isComposite(entry.value)) entry,
    ];
    if (candidates.isEmpty) return null;
    final MapEntry(key: name, value: fieldType) =
        _pick<MapEntry<String, TypeNode>>(candidates);
    return FieldNode(
      name: NameNode(value: name),
      // Always the same alias for a field, so that selections never conflict.
      alias: random.nextInt(8) == 0 ? NameNode(value: '${name}Alias') : null,
      directives: _directives(),
      selectionSet: schema.isComposite(fieldType)
          ? selectionSet(namedType(fieldType), depth: depth - 1, maxLength: 4)
          : null,
    );
  }

  List<DirectiveNode> _directives() => [
        if (random.nextInt(4) == 0)
          DirectiveNode(
            name: NameNode(value: _pick(['include', 'skip'])),
            arguments: [
              ArgumentNode(
                name: const NameNode(value: 'if'),
                value: VariableNode(
                  name: NameNode(value: _pick(RandomQuery.variables)),
                ),
              ),
            ],
          ),
      ];
}

/// Executes a query as described in the GraphQL specification, with random
/// values.
class _Server {
  final QuerySchema schema;
  final Random random;
  final Map<String, FragmentDefinitionNode> fragments;
  final Map<String, bool> variables;

  _Server(this.schema, this.random, this.fragments, this.variables);

  Map<String, Object?> object(List<SelectionSetNode> sets, String type) {
    final fields = <String, List<FieldNode>>{};
    for (final set in sets) {
      _collectFields(set, type, fields);
    }
    return {
      '__typename': type,
      for (final MapEntry(key: responseKey, value: nodes) in fields.entries)
        if (responseKey != '__typename')
          responseKey: _value(
            schema.fields[type]![nodes.first.name.value]!,
            nodes.map((node) => node.selectionSet).nonNulls.toList(),
          ),
    };
  }

  void _collectFields(
    SelectionSetNode selectionSet,
    String type,
    Map<String, List<FieldNode>> fields,
  ) {
    for (final selection in selectionSet.selections) {
      if (!directivesOf(selection).every(_includes)) continue;
      switch (selection) {
        case FieldNode(:final alias, :final name):
          fields.putIfAbsent((alias ?? name).value, () => []).add(selection);
        case InlineFragmentNode(:final typeCondition, :final selectionSet):
          _collectIfApplies(typeCondition!, selectionSet, type, fields);
        case FragmentSpreadNode(:final name):
          final fragment = fragments[name.value]!;
          _collectIfApplies(
            fragment.typeCondition,
            fragment.selectionSet,
            type,
            fields,
          );
      }
    }
  }

  void _collectIfApplies(
    TypeConditionNode condition,
    SelectionSetNode selectionSet,
    String type,
    Map<String, List<FieldNode>> fields,
  ) {
    if (schema.possibleTypes[condition.on.name.value]!.contains(type)) {
      _collectFields(selectionSet, type, fields);
    }
  }

  bool _includes(DirectiveNode directive) {
    final value = directive.arguments.single.value as VariableNode;
    return variables[value.name.value]! == (directive.name.value == 'include');
  }

  Object? _value(TypeNode type, List<SelectionSetNode> selectionSets) {
    if (!type.isNonNull && random.nextInt(5) == 0) return null;
    if (type is ListTypeNode) {
      return [
        for (var i = random.nextInt(3); i > 0; i--)
          _value(type.type, selectionSets),
      ];
    }
    final name = namedType(type);
    return switch (name) {
      'ID' => '${random.nextInt(100)}',
      'String' => 'text ${random.nextInt(10)}',
      'Int' => random.nextInt(10),
      // Servers can send whole numbers without a decimal point.
      'Float' => random.nextBool() ? 2 : 2.5,
      _ => object(
          selectionSets,
          schema.possibleTypes[name]!
              .elementAt(random.nextInt(schema.possibleTypes[name]!.length)),
        ),
    };
  }
}
