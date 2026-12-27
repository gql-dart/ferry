import 'package:ferry/ferry.dart';
import 'package:ferry_generator2_end_to_end/edge_cases/__generated__/string_literals.req.gql.dart';
import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.schema.gql.dart';
import 'package:ferry_generator2_end_to_end/selection_merging/__generated__/conditional_fragments.data.gql.dart';
import 'package:ferry_generator2_end_to_end/selection_merging/__generated__/nested_selections.data.gql.dart';
import 'package:ferry_generator2_end_to_end/selection_merging/__generated__/type_conditions.data.gql.dart';
import 'package:ferry_generator2_end_to_end/selection_merging/__generated__/type_conditions.req.gql.dart';
import 'package:ferry_generator2_end_to_end/variables/__generated__/nullable_variable_with_default.req.gql.dart';
import 'package:ferry_generator2_end_to_end/variables/__generated__/nullable_variable_with_default.var.gql.dart';
import 'package:gql/ast.dart';
import 'package:gql_exec/gql_exec.dart';
import 'package:test/test.dart';

const _luke = {
  '__typename': 'Human',
  'id': '1000',
  'name': 'Luke',
  'homePlanet': 'Tatooine',
};
const _r2 = {'__typename': 'Droid', 'id': '2001', 'name': 'R2-D2'};

void main() {
  group('type conditions', () {
    const json = {
      '__typename': 'Query',
      'search': [
        _luke,
        _r2,
        {'__typename': 'Starship', 'id': '3000'},
      ],
    };

    test('that overlap keep the fields of all matching conditions', () {
      final data = GOverlappingTypeConditionsData.fromJson(json);

      final human =
          data.search![0] as GOverlappingTypeConditionsData_search__asHuman;
      expect(human.id, '1000');
      expect(human.name, 'Luke');
      expect(human.homePlanet, 'Tatooine');
      expect(
        data.search![1],
        isA<GOverlappingTypeConditionsData_search__asCharacter>(),
      );
      expect(data.toJson(), json);
    });

    test('that overlap keep all fields in the cache', () async {
      final client = Client(
        link: Link.function(
          (request, [forward]) =>
              Stream.value(const Response(data: json, response: json)),
        ),
        cache: Cache(possibleTypes: possibleTypesMap),
      );
      addTearDown(client.dispose);

      final response =
          await client.request(GOverlappingTypeConditionsReq()).first;

      expect(response.hasErrors, isFalse);
      expect(client.cache.store.get('Human:1000'), _luke);
      expect(
        client.cache.readQuery(GOverlappingTypeConditionsReq())?.toJson(),
        json,
      );
    });

    test('can be nested', () {
      const json = {
        '__typename': 'Query',
        'search': [
          {'__typename': 'Human', 'id': '1000', 'homePlanet': 'Tatooine'},
          {'__typename': 'Droid', 'id': '2001'},
        ],
      };
      final data = GNestedTypeConditionsData.fromJson(json);

      final human =
          data.search![0] as GNestedTypeConditionsData_search__asHuman;
      expect(human.homePlanet, 'Tatooine');
      expect(data.toJson(), json);
    });

    test('in a fragment are resolved for a concrete parent type', () {
      const json = {'__typename': 'Query', 'human': _luke};
      final human = GFragmentOnConcreteTypeData.fromJson(json).human!;

      final GCharacterWithHumanDetails__asHuman details = human;
      expect(details.homePlanet, 'Tatooine');
      expect(human.toJson(), _luke);
    });
  });

  group('spreading a fragment on a narrower type', () {
    test('uses the fragment only for matching objects', () {
      const human = {'__typename': 'Human', 'id': '1000', 'name': 'Luke'};
      final data = GNarrowerFragmentSpreadData.fromJson(
        {'__typename': 'Query', 'hero': human},
      );
      expect((data.hero! as GHumanOnly).name, 'Luke');
      expect(data.hero!.toJson(), human);
    });

    test('does not fail for other objects', () {
      final data = GNarrowerFragmentSpreadData.fromJson({
        '__typename': 'Query',
        'hero': {'__typename': 'Droid'},
      });
      expect(data.hero, isA<GNarrowerFragmentSpreadData_hero__unknown>());
    });
  });

  group('nested selections of a type condition', () {
    const connection = {
      '__typename': 'FriendsConnection',
      'totalCount': 3,
      'pageInfo': {'__typename': 'PageInfo', 'hasNextPage': true},
    };

    test('extend those of the base selection', () {
      const json = {
        '__typename': 'Query',
        'hero': {
          '__typename': 'Human',
          'id': '1000',
          'friendsConnection': connection,
        },
      };
      final data = GRefinedNestedSelectionData.fromJson(json);

      expect(data.toJson(), json);
      // The base class exposes what is selected for every hero.
      expect(data.hero!.friendsConnection.totalCount, 3);
      final human = data.hero! as GRefinedNestedSelectionData_hero__asHuman;
      expect(human.friendsConnection.totalCount, 3);
      expect(human.friendsConnection.pageInfo.hasNextPage, isTrue);
    });

    test('support copyWith and equality through the base type', () {
      GRefinedNestedSelectionData_hero parse() =>
          GRefinedNestedSelectionData_hero.fromJson(const {
            '__typename': 'Human',
            'id': '1000',
            'friendsConnection': connection,
          });
      final GRefinedNestedSelectionData_hero_friendsConnection refined =
          parse().friendsConnection;
      expect(refined, parse().friendsConnection);
      expect(refined.hashCode, parse().friendsConnection.hashCode);

      final changed = refined.copyWith(totalCount: 4);
      expect(changed.toJson(), {...connection, 'totalCount': 4});

      final base = GRefinedNestedSelectionData_hero_friendsConnection(
        totalCount: 3,
      );
      expect(base == refined, isFalse);
      expect(refined == base, isFalse);
    });

    test('are converted to JSON only once', () {
      final counting = _CountingConnection();
      final hero = GRefinedNestedSelectionData_hero__asHuman(
        id: '1000',
        friendsConnection: counting,
      );

      expect(hero.toJson()['friendsConnection'], connection);
      expect(counting.conversions, 1);
    });

    test('extend a polymorphic base selection', () {
      const json = {
        '__typename': 'Query',
        'hero': {
          '__typename': 'Human',
          'friends': [
            {
              '__typename': 'Human',
              'id': '1',
              'name': 'Leia',
              'homePlanet': 'Alderaan',
            },
            {
              '__typename': 'Droid',
              'id': '2',
              'name': 'R2-D2',
              'primaryFunction': 'Astromech',
            },
          ],
        },
      };
      final data = GRefinedPolymorphicSelectionData.fromJson(json);
      expect(data.toJson(), json);

      final descriptions = [
        for (final friend in data.hero!.friends!) _describe(friend!),
      ];
      expect(descriptions, ['Leia', 'R2-D2: Astromech']);
      expect(
        data.hero!.friends![1]!.maybeWhen(
          droid: (droid) => droid.primaryFunction,
          orElse: () => null,
        ),
        'Astromech',
      );
    });

    test('extend a reused fragment', () {
      const hero = {
        '__typename': 'Human',
        'id': '1000',
        'friendsConnection': connection,
      };
      final data = GHeroWithConnectionData.fromJson(hero);

      expect(data.toJson(), hero);
      final GConnectionCount count = data.friendsConnection;
      expect(count.totalCount, 3);
      final human = data as GHeroWithConnection__asHuman;
      expect(human.friendsConnection.pageInfo.hasNextPage, isTrue);
    });
  });

  group('conditional fragments', () {
    const details = {
      'name': 'Luke',
      'appearsIn': ['JEDI'],
      'friendsConnection': {
        '__typename': 'FriendsConnection',
        'pageInfo': {'__typename': 'PageInfo', 'hasNextPage': false},
      },
    };

    test('can be skipped', () {
      final spread = GConditionalSpreadData_human.fromJson(
        {'__typename': 'Human', 'id': '1000'},
      );
      expect(spread.id, '1000');
      expect(spread.name, isNull);
      expect(spread.appearsIn, isNull);
      expect(spread.friendsConnection, isNull);

      final only = GConditionalSpreadOnlyData_human.fromJson(
        {'__typename': 'Human'},
      );
      expect(only.name, isNull);

      for (final type in ['Human', 'Droid']) {
        final inline = GConditionalInlineFragmentData_hero.fromJson(
          {'__typename': type, 'id': '1'},
        );
        expect(inline.id, '1');
        expect(inline.name, isNull);
      }
    });

    test('can be included', () {
      final json = {'__typename': 'Human', 'id': '1000', ...details};
      final human = GConditionalSpreadData_human.fromJson(json);
      expect(human.name, 'Luke');
      // Complete whenever it is present.
      expect(human.friendsConnection!.pageInfo.hasNextPage, isFalse);
      expect(human.toJson(), json);
    });

    test('do not make fields nullable that are selected elsewhere', () {
      final human = GConditionalAndUnconditionalFieldData_human.fromJson({
        '__typename': 'Human',
        'name': 'Luke',
        'friendsConnection': {
          '__typename': 'FriendsConnection',
          'totalCount': 3,
        },
      });
      final String name = human.name;
      expect(name, 'Luke');
      expect(human.friendsConnection.totalCount, 3);
      expect(human.friendsConnection.pageInfo, isNull);
    });
  });

  test('string literals keep special characters', () {
    final operation = GStringLiteralsReq()
        .operation
        .document
        .definitions
        .whereType<OperationDefinitionNode>()
        .single;
    final texts = {
      for (final field
          in operation.selectionSet.selections.whereType<FieldNode>())
        if (field.arguments.isNotEmpty)
          field.alias!.value:
              (field.arguments.single.value as StringValueNode).value,
    };

    expect(texts['dollar'], r'costs $5 or ${price}');
    expect(texts['escapes'], 'it\'s a "quoted" back\\slash\n\ttab');
    expect(texts['block'], contains(r'first $line'));
    expect(texts['block'], contains(r"'second' \ line"));
  });

  test('nullable variables with a default fit non-null arguments', () {
    final request = GReviewsForDefaultEpisodeReq(
        vars: const GReviewsForDefaultEpisodeVars());
    expect(request.varsToJson(), isEmpty);
  });
}

/// The switch has to stay exhaustive although branches of the parent selection
/// add more subtypes.
String _describe(GRefinedPolymorphicSelectionData_hero_friends friend) =>
    switch (friend) {
      GRefinedPolymorphicSelectionData_hero_friends__asDroid() =>
        '${friend.name}: ${friend.primaryFunction}',
      GRefinedPolymorphicSelectionData_hero_friends__unknown() => friend.name,
    };

class _CountingConnection
    extends GRefinedNestedSelectionData_hero__asHuman_friendsConnection {
  int conversions = 0;

  _CountingConnection()
      : super(
          totalCount: 3,
          pageInfo:
              const GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo(
            hasNextPage: true,
          ),
        );

  @override
  Map<String, dynamic> toJson() {
    conversions++;
    return super.toJson();
  }
}
