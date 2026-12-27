// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

/// A character from the Star Wars universe.
abstract class GCharacterWithHumanDetails {
  String get name;
  String get G__typename;
}

abstract class GCharacterWithHumanDetails__asHuman
    implements GCharacterWithHumanDetails {
  String? get homePlanet;
  String get G__typename;
}

/// A character from the Star Wars universe.
sealed class GCharacterWithHumanDetailsData
    implements GCharacterWithHumanDetails {
  const GCharacterWithHumanDetailsData({
    required this.name,
    required this.G__typename,
  });

  factory GCharacterWithHumanDetailsData.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GCharacterWithHumanDetailsData__asHuman.fromJson(json);
      default:
        return GCharacterWithHumanDetailsData__unknown.fromJson(json);
    }
  }

  final String name;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['name'] = this.name;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GCharacterWithHumanDetailsDataWhenExtension
    on GCharacterWithHumanDetailsData {
  _T when<_T>({
    required _T Function(GCharacterWithHumanDetailsData__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GCharacterWithHumanDetailsData__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GCharacterWithHumanDetailsData__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GCharacterWithHumanDetailsData__asHuman);
      default:
        return orElse();
    }
  }
}

class GCharacterWithHumanDetailsData__asHuman
    extends GCharacterWithHumanDetailsData
    implements GCharacterWithHumanDetails, GCharacterWithHumanDetails__asHuman {
  GCharacterWithHumanDetailsData__asHuman({
    required String name,
    String G__typename = 'Human',
    this.homePlanet,
  }) : super(name: name, G__typename: G__typename);

  factory GCharacterWithHumanDetailsData__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GCharacterWithHumanDetailsData__asHuman(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
      homePlanet:
          json['homePlanet'] == null ? null : (json['homePlanet'] as String),
    );
  }

  final String? homePlanet;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$homePlanetValue = this.homePlanet;
    _$result['homePlanet'] =
        _$homePlanetValue == null ? null : _$homePlanetValue;
    return _$result;
  }

  GCharacterWithHumanDetailsData__asHuman copyWith({
    String? name,
    String? G__typename,
    String? homePlanet,
    bool homePlanetIsSet = false,
  }) {
    return GCharacterWithHumanDetailsData__asHuman(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GCharacterWithHumanDetailsData__asHuman &&
            name == other.name &&
            G__typename == other.G__typename &&
            homePlanet == other.homePlanet);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename, homePlanet);
  }

  @override
  String toString() {
    return 'GCharacterWithHumanDetailsData__asHuman(name: $name, G__typename: $G__typename, homePlanet: $homePlanet)';
  }
}

/// A character from the Star Wars universe.
class GCharacterWithHumanDetailsData__unknown
    extends GCharacterWithHumanDetailsData
    implements GCharacterWithHumanDetails {
  GCharacterWithHumanDetailsData__unknown({
    required String name,
    required String G__typename,
  }) : super(name: name, G__typename: G__typename);

  factory GCharacterWithHumanDetailsData__unknown.fromJson(
      Map<String, dynamic> json) {
    return GCharacterWithHumanDetailsData__unknown(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GCharacterWithHumanDetailsData__unknown copyWith({
    String? name,
    String? G__typename,
  }) {
    return GCharacterWithHumanDetailsData__unknown(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GCharacterWithHumanDetailsData__unknown &&
            name == other.name &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename);
  }

  @override
  String toString() {
    return 'GCharacterWithHumanDetailsData__unknown(name: $name, G__typename: $G__typename)';
  }
}

abstract class GHumanOnly {
  String get id;
  String get name;
  String get G__typename;
}

class GHumanOnlyData implements GHumanOnly {
  const GHumanOnlyData({
    required this.id,
    required this.name,
    this.G__typename = 'Human',
  });

  factory GHumanOnlyData.fromJson(Map<String, dynamic> json) {
    return GHumanOnlyData(
      id: (json['id'] as String),
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  final String id;

  final String name;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    _$result['name'] = this.name;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHumanOnlyData copyWith({
    String? id,
    String? name,
    String? G__typename,
  }) {
    return GHumanOnlyData(
      id: id ?? this.id,
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHumanOnlyData &&
            id == other.id &&
            name == other.name &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, name, G__typename);
  }

  @override
  String toString() {
    return 'GHumanOnlyData(id: $id, name: $name, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GOverlappingTypeConditionsData {
  GOverlappingTypeConditionsData({
    List<GOverlappingTypeConditionsData_search?>? search,
    this.G__typename = 'Query',
  }) : search = search == null ? null : List.unmodifiable(search);

  factory GOverlappingTypeConditionsData.fromJson(Map<String, dynamic> json) {
    return GOverlappingTypeConditionsData(
      search: json['search'] == null
          ? null
          : List<GOverlappingTypeConditionsData_search?>.unmodifiable(
              (json['search'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GOverlappingTypeConditionsData_search.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  final List<GOverlappingTypeConditionsData_search?>? search;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$searchValue = this.search;
    _$result['search'] = _$searchValue == null
        ? null
        : _$searchValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GOverlappingTypeConditionsData copyWith({
    List<GOverlappingTypeConditionsData_search?>? search,
    bool searchIsSet = false,
    String? G__typename,
  }) {
    return GOverlappingTypeConditionsData(
      search: search != null || searchIsSet ? search : this.search,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GOverlappingTypeConditionsData &&
            _gqlUtils.listEquals(search, other.search) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(search), G__typename);
  }

  @override
  String toString() {
    return 'GOverlappingTypeConditionsData(search: $search, G__typename: $G__typename)';
  }
}

sealed class GOverlappingTypeConditionsData_search {
  const GOverlappingTypeConditionsData_search({required this.G__typename});

  factory GOverlappingTypeConditionsData_search.fromJson(
      Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GOverlappingTypeConditionsData_search__asHuman.fromJson(json);
      case 'Starship':
        return GOverlappingTypeConditionsData_search__asStarship.fromJson(json);
      case 'Droid':
        return GOverlappingTypeConditionsData_search__asCharacter.fromJson(
            json);
      default:
        return GOverlappingTypeConditionsData_search__unknown.fromJson(json);
    }
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GOverlappingTypeConditionsData_searchWhenExtension
    on GOverlappingTypeConditionsData_search {
  _T when<_T>({
    required _T Function(GOverlappingTypeConditionsData_search__asCharacter)
        character,
    required _T Function(GOverlappingTypeConditionsData_search__asHuman) human,
    required _T Function(GOverlappingTypeConditionsData_search__asStarship)
        starship,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GOverlappingTypeConditionsData_search__asHuman);
      case 'Starship':
        return starship(
            this as GOverlappingTypeConditionsData_search__asStarship);
      case 'Droid':
        return character(
            this as GOverlappingTypeConditionsData_search__asCharacter);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GOverlappingTypeConditionsData_search__asCharacter)? character,
    _T Function(GOverlappingTypeConditionsData_search__asHuman)? human,
    _T Function(GOverlappingTypeConditionsData_search__asStarship)? starship,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GOverlappingTypeConditionsData_search__asHuman);
      case 'Starship':
        return starship == null
            ? orElse()
            : starship(
                this as GOverlappingTypeConditionsData_search__asStarship);
      case 'Droid':
        return character == null
            ? orElse()
            : character(
                this as GOverlappingTypeConditionsData_search__asCharacter);
      default:
        return orElse();
    }
  }
}

/// A character from the Star Wars universe.
class GOverlappingTypeConditionsData_search__asCharacter
    extends GOverlappingTypeConditionsData_search {
  GOverlappingTypeConditionsData_search__asCharacter({
    required String G__typename,
    required this.id,
    required this.name,
  }) : super(G__typename: G__typename);

  factory GOverlappingTypeConditionsData_search__asCharacter.fromJson(
      Map<String, dynamic> json) {
    return GOverlappingTypeConditionsData_search__asCharacter(
      G__typename: (json['__typename'] as String),
      id: (json['id'] as String),
      name: (json['name'] as String),
    );
  }

  final String id;

  final String name;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['id'] = this.id;
    _$result['name'] = this.name;
    return _$result;
  }

  GOverlappingTypeConditionsData_search__asCharacter copyWith({
    String? G__typename,
    String? id,
    String? name,
  }) {
    return GOverlappingTypeConditionsData_search__asCharacter(
      G__typename: G__typename ?? this.G__typename,
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GOverlappingTypeConditionsData_search__asCharacter &&
            G__typename == other.G__typename &&
            id == other.id &&
            name == other.name);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, id, name);
  }

  @override
  String toString() {
    return 'GOverlappingTypeConditionsData_search__asCharacter(G__typename: $G__typename, id: $id, name: $name)';
  }
}

class GOverlappingTypeConditionsData_search__asHuman
    extends GOverlappingTypeConditionsData_search {
  GOverlappingTypeConditionsData_search__asHuman({
    String G__typename = 'Human',
    this.homePlanet,
    required this.id,
    required this.name,
  }) : super(G__typename: G__typename);

  factory GOverlappingTypeConditionsData_search__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GOverlappingTypeConditionsData_search__asHuman(
      G__typename: (json['__typename'] as String),
      homePlanet:
          json['homePlanet'] == null ? null : (json['homePlanet'] as String),
      id: (json['id'] as String),
      name: (json['name'] as String),
    );
  }

  final String? homePlanet;

  final String id;

  final String name;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$homePlanetValue = this.homePlanet;
    _$result['homePlanet'] =
        _$homePlanetValue == null ? null : _$homePlanetValue;
    _$result['id'] = this.id;
    _$result['name'] = this.name;
    return _$result;
  }

  GOverlappingTypeConditionsData_search__asHuman copyWith({
    String? G__typename,
    String? homePlanet,
    bool homePlanetIsSet = false,
    String? id,
    String? name,
  }) {
    return GOverlappingTypeConditionsData_search__asHuman(
      G__typename: G__typename ?? this.G__typename,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GOverlappingTypeConditionsData_search__asHuman &&
            G__typename == other.G__typename &&
            homePlanet == other.homePlanet &&
            id == other.id &&
            name == other.name);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, homePlanet, id, name);
  }

  @override
  String toString() {
    return 'GOverlappingTypeConditionsData_search__asHuman(G__typename: $G__typename, homePlanet: $homePlanet, id: $id, name: $name)';
  }
}

class GOverlappingTypeConditionsData_search__asStarship
    extends GOverlappingTypeConditionsData_search {
  GOverlappingTypeConditionsData_search__asStarship({
    String G__typename = 'Starship',
    required this.id,
  }) : super(G__typename: G__typename);

  factory GOverlappingTypeConditionsData_search__asStarship.fromJson(
      Map<String, dynamic> json) {
    return GOverlappingTypeConditionsData_search__asStarship(
      G__typename: (json['__typename'] as String),
      id: (json['id'] as String),
    );
  }

  final String id;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['id'] = this.id;
    return _$result;
  }

  GOverlappingTypeConditionsData_search__asStarship copyWith({
    String? G__typename,
    String? id,
  }) {
    return GOverlappingTypeConditionsData_search__asStarship(
      G__typename: G__typename ?? this.G__typename,
      id: id ?? this.id,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GOverlappingTypeConditionsData_search__asStarship &&
            G__typename == other.G__typename &&
            id == other.id);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, id);
  }

  @override
  String toString() {
    return 'GOverlappingTypeConditionsData_search__asStarship(G__typename: $G__typename, id: $id)';
  }
}

class GOverlappingTypeConditionsData_search__unknown
    extends GOverlappingTypeConditionsData_search {
  GOverlappingTypeConditionsData_search__unknown({required String G__typename})
      : super(G__typename: G__typename);

  factory GOverlappingTypeConditionsData_search__unknown.fromJson(
      Map<String, dynamic> json) {
    return GOverlappingTypeConditionsData_search__unknown(
        G__typename: (json['__typename'] as String));
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GOverlappingTypeConditionsData_search__unknown copyWith(
      {String? G__typename}) {
    return GOverlappingTypeConditionsData_search__unknown(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GOverlappingTypeConditionsData_search__unknown &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GOverlappingTypeConditionsData_search__unknown(G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GNestedTypeConditionsData {
  GNestedTypeConditionsData({
    List<GNestedTypeConditionsData_search?>? search,
    this.G__typename = 'Query',
  }) : search = search == null ? null : List.unmodifiable(search);

  factory GNestedTypeConditionsData.fromJson(Map<String, dynamic> json) {
    return GNestedTypeConditionsData(
      search: json['search'] == null
          ? null
          : List<GNestedTypeConditionsData_search?>.unmodifiable(
              (json['search'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GNestedTypeConditionsData_search.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  final List<GNestedTypeConditionsData_search?>? search;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$searchValue = this.search;
    _$result['search'] = _$searchValue == null
        ? null
        : _$searchValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GNestedTypeConditionsData copyWith({
    List<GNestedTypeConditionsData_search?>? search,
    bool searchIsSet = false,
    String? G__typename,
  }) {
    return GNestedTypeConditionsData(
      search: search != null || searchIsSet ? search : this.search,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNestedTypeConditionsData &&
            _gqlUtils.listEquals(search, other.search) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(search), G__typename);
  }

  @override
  String toString() {
    return 'GNestedTypeConditionsData(search: $search, G__typename: $G__typename)';
  }
}

sealed class GNestedTypeConditionsData_search {
  const GNestedTypeConditionsData_search({required this.G__typename});

  factory GNestedTypeConditionsData_search.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GNestedTypeConditionsData_search__asHuman.fromJson(json);
      case 'Droid':
        return GNestedTypeConditionsData_search__asCharacter.fromJson(json);
      default:
        return GNestedTypeConditionsData_search__unknown.fromJson(json);
    }
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GNestedTypeConditionsData_searchWhenExtension
    on GNestedTypeConditionsData_search {
  _T when<_T>({
    required _T Function(GNestedTypeConditionsData_search__asCharacter)
        character,
    required _T Function(GNestedTypeConditionsData_search__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GNestedTypeConditionsData_search__asHuman);
      case 'Droid':
        return character(this as GNestedTypeConditionsData_search__asCharacter);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GNestedTypeConditionsData_search__asCharacter)? character,
    _T Function(GNestedTypeConditionsData_search__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GNestedTypeConditionsData_search__asHuman);
      case 'Droid':
        return character == null
            ? orElse()
            : character(this as GNestedTypeConditionsData_search__asCharacter);
      default:
        return orElse();
    }
  }
}

/// A character from the Star Wars universe.
class GNestedTypeConditionsData_search__asCharacter
    extends GNestedTypeConditionsData_search {
  GNestedTypeConditionsData_search__asCharacter({
    required String G__typename,
    required this.id,
  }) : super(G__typename: G__typename);

  factory GNestedTypeConditionsData_search__asCharacter.fromJson(
      Map<String, dynamic> json) {
    return GNestedTypeConditionsData_search__asCharacter(
      G__typename: (json['__typename'] as String),
      id: (json['id'] as String),
    );
  }

  final String id;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['id'] = this.id;
    return _$result;
  }

  GNestedTypeConditionsData_search__asCharacter copyWith({
    String? G__typename,
    String? id,
  }) {
    return GNestedTypeConditionsData_search__asCharacter(
      G__typename: G__typename ?? this.G__typename,
      id: id ?? this.id,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNestedTypeConditionsData_search__asCharacter &&
            G__typename == other.G__typename &&
            id == other.id);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, id);
  }

  @override
  String toString() {
    return 'GNestedTypeConditionsData_search__asCharacter(G__typename: $G__typename, id: $id)';
  }
}

class GNestedTypeConditionsData_search__asHuman
    extends GNestedTypeConditionsData_search {
  GNestedTypeConditionsData_search__asHuman({
    String G__typename = 'Human',
    this.homePlanet,
    required this.id,
  }) : super(G__typename: G__typename);

  factory GNestedTypeConditionsData_search__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GNestedTypeConditionsData_search__asHuman(
      G__typename: (json['__typename'] as String),
      homePlanet:
          json['homePlanet'] == null ? null : (json['homePlanet'] as String),
      id: (json['id'] as String),
    );
  }

  final String? homePlanet;

  final String id;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$homePlanetValue = this.homePlanet;
    _$result['homePlanet'] =
        _$homePlanetValue == null ? null : _$homePlanetValue;
    _$result['id'] = this.id;
    return _$result;
  }

  GNestedTypeConditionsData_search__asHuman copyWith({
    String? G__typename,
    String? homePlanet,
    bool homePlanetIsSet = false,
    String? id,
  }) {
    return GNestedTypeConditionsData_search__asHuman(
      G__typename: G__typename ?? this.G__typename,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
      id: id ?? this.id,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNestedTypeConditionsData_search__asHuman &&
            G__typename == other.G__typename &&
            homePlanet == other.homePlanet &&
            id == other.id);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, homePlanet, id);
  }

  @override
  String toString() {
    return 'GNestedTypeConditionsData_search__asHuman(G__typename: $G__typename, homePlanet: $homePlanet, id: $id)';
  }
}

class GNestedTypeConditionsData_search__unknown
    extends GNestedTypeConditionsData_search {
  GNestedTypeConditionsData_search__unknown({required String G__typename})
      : super(G__typename: G__typename);

  factory GNestedTypeConditionsData_search__unknown.fromJson(
      Map<String, dynamic> json) {
    return GNestedTypeConditionsData_search__unknown(
        G__typename: (json['__typename'] as String));
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GNestedTypeConditionsData_search__unknown copyWith({String? G__typename}) {
    return GNestedTypeConditionsData_search__unknown(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNestedTypeConditionsData_search__unknown &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GNestedTypeConditionsData_search__unknown(G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GFragmentOnConcreteTypeData {
  const GFragmentOnConcreteTypeData({
    this.human,
    this.G__typename = 'Query',
  });

  factory GFragmentOnConcreteTypeData.fromJson(Map<String, dynamic> json) {
    return GFragmentOnConcreteTypeData(
      human: json['human'] == null
          ? null
          : GFragmentOnConcreteTypeData_human.fromJson(
              (json['human'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GFragmentOnConcreteTypeData_human? human;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$humanValue = this.human;
    _$result['human'] = _$humanValue == null ? null : _$humanValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GFragmentOnConcreteTypeData copyWith({
    GFragmentOnConcreteTypeData_human? human,
    bool humanIsSet = false,
    String? G__typename,
  }) {
    return GFragmentOnConcreteTypeData(
      human: human != null || humanIsSet ? human : this.human,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GFragmentOnConcreteTypeData &&
            human == other.human &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, human, G__typename);
  }

  @override
  String toString() {
    return 'GFragmentOnConcreteTypeData(human: $human, G__typename: $G__typename)';
  }
}

class GFragmentOnConcreteTypeData_human
    implements GCharacterWithHumanDetails__asHuman {
  const GFragmentOnConcreteTypeData_human({
    required this.id,
    required this.name,
    this.G__typename = 'Human',
    this.homePlanet,
  });

  factory GFragmentOnConcreteTypeData_human.fromJson(
      Map<String, dynamic> json) {
    return GFragmentOnConcreteTypeData_human(
      id: (json['id'] as String),
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
      homePlanet:
          json['homePlanet'] == null ? null : (json['homePlanet'] as String),
    );
  }

  final String id;

  final String name;

  final String G__typename;

  final String? homePlanet;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    _$result['name'] = this.name;
    _$result['__typename'] = this.G__typename;
    final _$homePlanetValue = this.homePlanet;
    _$result['homePlanet'] =
        _$homePlanetValue == null ? null : _$homePlanetValue;
    return _$result;
  }

  GFragmentOnConcreteTypeData_human copyWith({
    String? id,
    String? name,
    String? G__typename,
    String? homePlanet,
    bool homePlanetIsSet = false,
  }) {
    return GFragmentOnConcreteTypeData_human(
      id: id ?? this.id,
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GFragmentOnConcreteTypeData_human &&
            id == other.id &&
            name == other.name &&
            G__typename == other.G__typename &&
            homePlanet == other.homePlanet);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, name, G__typename, homePlanet);
  }

  @override
  String toString() {
    return 'GFragmentOnConcreteTypeData_human(id: $id, name: $name, G__typename: $G__typename, homePlanet: $homePlanet)';
  }
}

/// The query type for the schema.
class GNarrowerFragmentSpreadData {
  const GNarrowerFragmentSpreadData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GNarrowerFragmentSpreadData.fromJson(Map<String, dynamic> json) {
    return GNarrowerFragmentSpreadData(
      hero: json['hero'] == null
          ? null
          : GNarrowerFragmentSpreadData_hero.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GNarrowerFragmentSpreadData_hero? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GNarrowerFragmentSpreadData copyWith({
    GNarrowerFragmentSpreadData_hero? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GNarrowerFragmentSpreadData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNarrowerFragmentSpreadData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GNarrowerFragmentSpreadData(hero: $hero, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GNarrowerFragmentSpreadData_hero {
  const GNarrowerFragmentSpreadData_hero({required this.G__typename});

  factory GNarrowerFragmentSpreadData_hero.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GNarrowerFragmentSpreadData_hero__asHuman.fromJson(json);
      default:
        return GNarrowerFragmentSpreadData_hero__unknown.fromJson(json);
    }
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GNarrowerFragmentSpreadData_heroWhenExtension
    on GNarrowerFragmentSpreadData_hero {
  _T when<_T>({
    required _T Function(GNarrowerFragmentSpreadData_hero__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GNarrowerFragmentSpreadData_hero__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GNarrowerFragmentSpreadData_hero__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GNarrowerFragmentSpreadData_hero__asHuman);
      default:
        return orElse();
    }
  }
}

class GNarrowerFragmentSpreadData_hero__asHuman
    extends GNarrowerFragmentSpreadData_hero implements GHumanOnly {
  GNarrowerFragmentSpreadData_hero__asHuman({
    String G__typename = 'Human',
    required this.id,
    required this.name,
  }) : super(G__typename: G__typename);

  factory GNarrowerFragmentSpreadData_hero__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GNarrowerFragmentSpreadData_hero__asHuman(
      G__typename: (json['__typename'] as String),
      id: (json['id'] as String),
      name: (json['name'] as String),
    );
  }

  final String id;

  final String name;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['id'] = this.id;
    _$result['name'] = this.name;
    return _$result;
  }

  GNarrowerFragmentSpreadData_hero__asHuman copyWith({
    String? G__typename,
    String? id,
    String? name,
  }) {
    return GNarrowerFragmentSpreadData_hero__asHuman(
      G__typename: G__typename ?? this.G__typename,
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNarrowerFragmentSpreadData_hero__asHuman &&
            G__typename == other.G__typename &&
            id == other.id &&
            name == other.name);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, id, name);
  }

  @override
  String toString() {
    return 'GNarrowerFragmentSpreadData_hero__asHuman(G__typename: $G__typename, id: $id, name: $name)';
  }
}

/// A character from the Star Wars universe.
class GNarrowerFragmentSpreadData_hero__unknown
    extends GNarrowerFragmentSpreadData_hero {
  GNarrowerFragmentSpreadData_hero__unknown({required String G__typename})
      : super(G__typename: G__typename);

  factory GNarrowerFragmentSpreadData_hero__unknown.fromJson(
      Map<String, dynamic> json) {
    return GNarrowerFragmentSpreadData_hero__unknown(
        G__typename: (json['__typename'] as String));
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GNarrowerFragmentSpreadData_hero__unknown copyWith({String? G__typename}) {
    return GNarrowerFragmentSpreadData_hero__unknown(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GNarrowerFragmentSpreadData_hero__unknown &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GNarrowerFragmentSpreadData_hero__unknown(G__typename: $G__typename)';
  }
}
