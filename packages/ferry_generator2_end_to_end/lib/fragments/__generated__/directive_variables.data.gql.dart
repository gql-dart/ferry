// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

/// A character from the Star Wars universe.
abstract class GHeroWithDirectives {
  String get id;
  String? get name;
  GHeroWithDirectives_friendsConnection? get friendsConnection;
  String get G__typename;
}

abstract class GHeroWithDirectives_friendsConnection {
  int? get totalCount;
  String get G__typename;
}

/// A character from the Star Wars universe.
class GHeroWithDirectivesData implements GHeroWithDirectives {
  const GHeroWithDirectivesData({
    required this.id,
    this.name,
    this.friendsConnection,
    required this.G__typename,
  });

  factory GHeroWithDirectivesData.fromJson(Map<String, dynamic> json) {
    return GHeroWithDirectivesData(
      id: (json['id'] as String),
      name: json['name'] == null ? null : (json['name'] as String),
      friendsConnection: json['friendsConnection'] == null
          ? null
          : GHeroWithDirectivesData_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final String id;

  final String? name;

  final GHeroWithDirectivesData_friendsConnection? friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    final _$nameValue = this.name;
    _$result['name'] = _$nameValue == null ? null : _$nameValue;
    final _$friendsConnectionValue = this.friendsConnection;
    _$result['friendsConnection'] = _$friendsConnectionValue == null
        ? null
        : _$friendsConnectionValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHeroWithDirectivesData copyWith({
    String? id,
    String? name,
    bool nameIsSet = false,
    GHeroWithDirectivesData_friendsConnection? friendsConnection,
    bool friendsConnectionIsSet = false,
    String? G__typename,
  }) {
    return GHeroWithDirectivesData(
      id: id ?? this.id,
      name: name != null || nameIsSet ? name : this.name,
      friendsConnection: friendsConnection != null || friendsConnectionIsSet
          ? friendsConnection
          : this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithDirectivesData &&
            id == other.id &&
            name == other.name &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, name, friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithDirectivesData(id: $id, name: $name, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GHeroWithDirectivesData_friendsConnection
    implements GHeroWithDirectives_friendsConnection {
  const GHeroWithDirectivesData_friendsConnection({
    this.totalCount,
    this.G__typename = 'FriendsConnection',
  });

  factory GHeroWithDirectivesData_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GHeroWithDirectivesData_friendsConnection(
      totalCount:
          json['totalCount'] == null ? null : (json['totalCount'] as int),
      G__typename: (json['__typename'] as String),
    );
  }

  final int? totalCount;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$totalCountValue = this.totalCount;
    _$result['totalCount'] =
        _$totalCountValue == null ? null : _$totalCountValue;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHeroWithDirectivesData_friendsConnection copyWith({
    int? totalCount,
    bool totalCountIsSet = false,
    String? G__typename,
  }) {
    return GHeroWithDirectivesData_friendsConnection(
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithDirectivesData_friendsConnection &&
            totalCount == other.totalCount &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, totalCount, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithDirectivesData_friendsConnection(totalCount: $totalCount, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GDirectiveVariablesData {
  const GDirectiveVariablesData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GDirectiveVariablesData.fromJson(Map<String, dynamic> json) {
    return GDirectiveVariablesData(
      hero: json['hero'] == null
          ? null
          : GHeroWithDirectivesData.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GHeroWithDirectivesData? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GDirectiveVariablesData copyWith({
    GHeroWithDirectivesData? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GDirectiveVariablesData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GDirectiveVariablesData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GDirectiveVariablesData(hero: $hero, G__typename: $G__typename)';
  }
}
