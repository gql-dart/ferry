# ferry_generator2 example

Add the dependencies:

```sh
dart pub add ferry ferry_exec gql gql_exec gql_http_link
dart pub add dev:build_runner dev:ferry_generator2
```

Save the schema as `lib/graphql/schema.graphql`:

```graphql
type Query {
  hero(id: ID!): Character
}

interface Character {
  id: ID!
  name: String!
}

type Human implements Character {
  id: ID!
  name: String!
  homePlanet: String
}

type Droid implements Character {
  id: ID!
  name: String!
  primaryFunction: String
}
```

Configure the generator in `build.yaml`:

```yaml
targets:
  $default:
    builders:
      ferry_generator2|graphql_builder:
        options:
          schema:
            file: your_package|lib/graphql/schema.graphql
          data_classes:
            utils:
              copy_with: true
              equals: true
              hash_code: true
              to_string: true
```

Write a query in `lib/graphql/hero.graphql`:

```graphql
query Hero($id: ID!) {
  hero(id: $id) {
    id
    name
    ... on Human {
      homePlanet
    }
  }
}
```

Run the generator:

```sh
dart run build_runner build
```

Then use the generated classes:

```dart
import 'package:ferry/ferry.dart';
import 'package:gql_http_link/gql_http_link.dart';
import 'package:your_package/graphql/__generated__/hero.data.gql.dart';
import 'package:your_package/graphql/__generated__/hero.req.gql.dart';
import 'package:your_package/graphql/__generated__/hero.var.gql.dart';

Future<void> main() async {
  final client = Client(link: HttpLink('https://example.com/graphql'));

  final response = await client
      .request(GHeroReq(vars: const GHeroVars(id: '1000')))
      .firstWhere((response) => !response.loading);

  switch (response.data?.hero) {
    case GHeroData_hero__asHuman(:final name, :final homePlanet):
      print('$name from $homePlanet');
    case GHeroData_hero(:final name):
      print(name);
    case null:
      print('No hero found: ${response.graphqlErrors}');
  }

  await client.dispose();
}
```

[pokemon_explorer2](https://github.com/gql-dart/ferry/tree/master/examples/pokemon_explorer2)
is a complete Flutter app that uses this generator.
