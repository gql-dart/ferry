// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

/// A character from the Star Wars universe.
abstract class GHeroWithConnection {
  String get id;
  GConnectionCount get friendsConnection;
  String get G__typename;
}

abstract class GHeroWithConnection__asHuman implements GHeroWithConnection {
  GHeroWithConnection__asHuman_friendsConnection get friendsConnection;
  String get G__typename;
}

abstract class GHeroWithConnection__asHuman_friendsConnection
    implements GConnectionCount {
  GHeroWithConnection__asHuman_friendsConnection_pageInfo get pageInfo;
  String get G__typename;
  int? get totalCount;
}

abstract class GHeroWithConnection__asHuman_friendsConnection_pageInfo {
  bool get hasNextPage;
  String get G__typename;
}

/// A character from the Star Wars universe.
sealed class GHeroWithConnectionData implements GHeroWithConnection {
  const GHeroWithConnectionData({
    required this.id,
    required this.friendsConnection,
    required this.G__typename,
  });

  factory GHeroWithConnectionData.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GHeroWithConnectionData__asHuman.fromJson(json);
      default:
        return GHeroWithConnectionData__unknown.fromJson(json);
    }
  }

  final String id;

  final GHeroWithConnectionData_friendsConnection friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GHeroWithConnectionDataWhenExtension on GHeroWithConnectionData {
  _T when<_T>({
    required _T Function(GHeroWithConnectionData__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GHeroWithConnectionData__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GHeroWithConnectionData__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GHeroWithConnectionData__asHuman);
      default:
        return orElse();
    }
  }
}

class GHeroWithConnectionData_friendsConnection implements GConnectionCount {
  const GHeroWithConnectionData_friendsConnection({
    this.totalCount,
    this.G__typename = 'FriendsConnection',
  });

  factory GHeroWithConnectionData_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GHeroWithConnectionData_friendsConnection(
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

  GHeroWithConnectionData_friendsConnection copyWith({
    int? totalCount,
    bool totalCountIsSet = false,
    String? G__typename,
  }) {
    return GHeroWithConnectionData_friendsConnection(
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithConnectionData_friendsConnection &&
            runtimeType == other.runtimeType &&
            totalCount == other.totalCount &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, totalCount, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithConnectionData_friendsConnection(totalCount: $totalCount, G__typename: $G__typename)';
  }
}

class GHeroWithConnectionData__asHuman extends GHeroWithConnectionData
    implements GHeroWithConnection, GHeroWithConnection__asHuman {
  GHeroWithConnectionData__asHuman({
    required String id,
    required this.friendsConnection,
    String G__typename = 'Human',
  }) : super(
            id: id,
            friendsConnection: friendsConnection,
            G__typename: G__typename);

  factory GHeroWithConnectionData__asHuman.fromJson(Map<String, dynamic> json) {
    return GHeroWithConnectionData__asHuman(
      id: (json['id'] as String),
      friendsConnection:
          GHeroWithConnectionData__asHuman_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GHeroWithConnectionData__asHuman_friendsConnection friendsConnection;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    return _$result;
  }

  GHeroWithConnectionData__asHuman copyWith({
    String? id,
    GHeroWithConnectionData__asHuman_friendsConnection? friendsConnection,
    String? G__typename,
  }) {
    return GHeroWithConnectionData__asHuman(
      id: id ?? this.id,
      friendsConnection: friendsConnection ?? this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithConnectionData__asHuman &&
            id == other.id &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithConnectionData__asHuman(id: $id, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GHeroWithConnectionData__asHuman_friendsConnection
    implements
        GHeroWithConnection__asHuman_friendsConnection,
        GConnectionCount,
        GHeroWithConnectionData_friendsConnection {
  const GHeroWithConnectionData__asHuman_friendsConnection({
    required this.pageInfo,
    this.G__typename = 'FriendsConnection',
    this.totalCount,
  });

  factory GHeroWithConnectionData__asHuman_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GHeroWithConnectionData__asHuman_friendsConnection(
      pageInfo:
          GHeroWithConnectionData__asHuman_friendsConnection_pageInfo.fromJson(
              (json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
      totalCount:
          json['totalCount'] == null ? null : (json['totalCount'] as int),
    );
  }

  final GHeroWithConnectionData__asHuman_friendsConnection_pageInfo pageInfo;

  final String G__typename;

  final int? totalCount;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['pageInfo'] = this.pageInfo.toJson();
    _$result['__typename'] = this.G__typename;
    final _$totalCountValue = this.totalCount;
    _$result['totalCount'] =
        _$totalCountValue == null ? null : _$totalCountValue;
    return _$result;
  }

  GHeroWithConnectionData__asHuman_friendsConnection copyWith({
    GHeroWithConnectionData__asHuman_friendsConnection_pageInfo? pageInfo,
    String? G__typename,
    int? totalCount,
    bool totalCountIsSet = false,
  }) {
    return GHeroWithConnectionData__asHuman_friendsConnection(
      pageInfo: pageInfo ?? this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithConnectionData__asHuman_friendsConnection &&
            runtimeType == other.runtimeType &&
            pageInfo == other.pageInfo &&
            G__typename == other.G__typename &&
            totalCount == other.totalCount);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, pageInfo, G__typename, totalCount);
  }

  @override
  String toString() {
    return 'GHeroWithConnectionData__asHuman_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename, totalCount: $totalCount)';
  }
}

class GHeroWithConnectionData__asHuman_friendsConnection_pageInfo
    implements GHeroWithConnection__asHuman_friendsConnection_pageInfo {
  const GHeroWithConnectionData__asHuman_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GHeroWithConnectionData__asHuman_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GHeroWithConnectionData__asHuman_friendsConnection_pageInfo(
      hasNextPage: (json['hasNextPage'] as bool),
      G__typename: (json['__typename'] as String),
    );
  }

  final bool hasNextPage;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['hasNextPage'] = this.hasNextPage;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHeroWithConnectionData__asHuman_friendsConnection_pageInfo copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GHeroWithConnectionData__asHuman_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithConnectionData__asHuman_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithConnectionData__asHuman_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
class GHeroWithConnectionData__unknown extends GHeroWithConnectionData
    implements GHeroWithConnection {
  GHeroWithConnectionData__unknown({
    required String id,
    required GHeroWithConnectionData_friendsConnection friendsConnection,
    required String G__typename,
  }) : super(
            id: id,
            friendsConnection: friendsConnection,
            G__typename: G__typename);

  factory GHeroWithConnectionData__unknown.fromJson(Map<String, dynamic> json) {
    return GHeroWithConnectionData__unknown(
      id: (json['id'] as String),
      friendsConnection: GHeroWithConnectionData_friendsConnection.fromJson(
          (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GHeroWithConnectionData__unknown copyWith({
    String? id,
    GHeroWithConnectionData_friendsConnection? friendsConnection,
    String? G__typename,
  }) {
    return GHeroWithConnectionData__unknown(
      id: id ?? this.id,
      friendsConnection: friendsConnection ?? this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithConnectionData__unknown &&
            id == other.id &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GHeroWithConnectionData__unknown(id: $id, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

abstract class GConnectionCount {
  int? get totalCount;
  String get G__typename;
}

class GConnectionCountData implements GConnectionCount {
  const GConnectionCountData({
    this.totalCount,
    this.G__typename = 'FriendsConnection',
  });

  factory GConnectionCountData.fromJson(Map<String, dynamic> json) {
    return GConnectionCountData(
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

  GConnectionCountData copyWith({
    int? totalCount,
    bool totalCountIsSet = false,
    String? G__typename,
  }) {
    return GConnectionCountData(
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConnectionCountData &&
            totalCount == other.totalCount &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, totalCount, G__typename);
  }

  @override
  String toString() {
    return 'GConnectionCountData(totalCount: $totalCount, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GRefinedNestedSelectionData {
  const GRefinedNestedSelectionData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GRefinedNestedSelectionData.fromJson(Map<String, dynamic> json) {
    return GRefinedNestedSelectionData(
      hero: json['hero'] == null
          ? null
          : GRefinedNestedSelectionData_hero.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GRefinedNestedSelectionData_hero? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GRefinedNestedSelectionData copyWith({
    GRefinedNestedSelectionData_hero? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GRefinedNestedSelectionData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData(hero: $hero, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GRefinedNestedSelectionData_hero {
  const GRefinedNestedSelectionData_hero({
    required this.id,
    required this.friendsConnection,
    required this.G__typename,
  });

  factory GRefinedNestedSelectionData_hero.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GRefinedNestedSelectionData_hero__asHuman.fromJson(json);
      default:
        return GRefinedNestedSelectionData_hero__unknown.fromJson(json);
    }
  }

  final String id;

  final GRefinedNestedSelectionData_hero_friendsConnection friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GRefinedNestedSelectionData_heroWhenExtension
    on GRefinedNestedSelectionData_hero {
  _T when<_T>({
    required _T Function(GRefinedNestedSelectionData_hero__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GRefinedNestedSelectionData_hero__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GRefinedNestedSelectionData_hero__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GRefinedNestedSelectionData_hero__asHuman);
      default:
        return orElse();
    }
  }
}

class GRefinedNestedSelectionData_hero_friendsConnection {
  const GRefinedNestedSelectionData_hero_friendsConnection({
    this.totalCount,
    this.G__typename = 'FriendsConnection',
  });

  factory GRefinedNestedSelectionData_hero_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GRefinedNestedSelectionData_hero_friendsConnection(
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

  GRefinedNestedSelectionData_hero_friendsConnection copyWith({
    int? totalCount,
    bool totalCountIsSet = false,
    String? G__typename,
  }) {
    return GRefinedNestedSelectionData_hero_friendsConnection(
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData_hero_friendsConnection &&
            runtimeType == other.runtimeType &&
            totalCount == other.totalCount &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, totalCount, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData_hero_friendsConnection(totalCount: $totalCount, G__typename: $G__typename)';
  }
}

class GRefinedNestedSelectionData_hero__asHuman
    extends GRefinedNestedSelectionData_hero {
  GRefinedNestedSelectionData_hero__asHuman({
    required String id,
    required this.friendsConnection,
    String G__typename = 'Human',
  }) : super(
            id: id,
            friendsConnection: friendsConnection,
            G__typename: G__typename);

  factory GRefinedNestedSelectionData_hero__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GRefinedNestedSelectionData_hero__asHuman(
      id: (json['id'] as String),
      friendsConnection:
          GRefinedNestedSelectionData_hero__asHuman_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GRefinedNestedSelectionData_hero__asHuman_friendsConnection
      friendsConnection;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    return _$result;
  }

  GRefinedNestedSelectionData_hero__asHuman copyWith({
    String? id,
    GRefinedNestedSelectionData_hero__asHuman_friendsConnection?
        friendsConnection,
    String? G__typename,
  }) {
    return GRefinedNestedSelectionData_hero__asHuman(
      id: id ?? this.id,
      friendsConnection: friendsConnection ?? this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData_hero__asHuman &&
            id == other.id &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData_hero__asHuman(id: $id, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GRefinedNestedSelectionData_hero__asHuman_friendsConnection
    implements GRefinedNestedSelectionData_hero_friendsConnection {
  const GRefinedNestedSelectionData_hero__asHuman_friendsConnection({
    required this.pageInfo,
    this.G__typename = 'FriendsConnection',
    this.totalCount,
  });

  factory GRefinedNestedSelectionData_hero__asHuman_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GRefinedNestedSelectionData_hero__asHuman_friendsConnection(
      pageInfo:
          GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo
              .fromJson((json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
      totalCount:
          json['totalCount'] == null ? null : (json['totalCount'] as int),
    );
  }

  final GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo
      pageInfo;

  final String G__typename;

  final int? totalCount;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['pageInfo'] = this.pageInfo.toJson();
    _$result['__typename'] = this.G__typename;
    final _$totalCountValue = this.totalCount;
    _$result['totalCount'] =
        _$totalCountValue == null ? null : _$totalCountValue;
    return _$result;
  }

  GRefinedNestedSelectionData_hero__asHuman_friendsConnection copyWith({
    GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo?
        pageInfo,
    String? G__typename,
    int? totalCount,
    bool totalCountIsSet = false,
  }) {
    return GRefinedNestedSelectionData_hero__asHuman_friendsConnection(
      pageInfo: pageInfo ?? this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData_hero__asHuman_friendsConnection &&
            runtimeType == other.runtimeType &&
            pageInfo == other.pageInfo &&
            G__typename == other.G__typename &&
            totalCount == other.totalCount);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, pageInfo, G__typename, totalCount);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData_hero__asHuman_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename, totalCount: $totalCount)';
  }
}

class GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo {
  const GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo(
      hasNextPage: (json['hasNextPage'] as bool),
      G__typename: (json['__typename'] as String),
    );
  }

  final bool hasNextPage;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['hasNextPage'] = this.hasNextPage;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo
      copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData_hero__asHuman_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
class GRefinedNestedSelectionData_hero__unknown
    extends GRefinedNestedSelectionData_hero {
  GRefinedNestedSelectionData_hero__unknown({
    required String id,
    required GRefinedNestedSelectionData_hero_friendsConnection
        friendsConnection,
    required String G__typename,
  }) : super(
            id: id,
            friendsConnection: friendsConnection,
            G__typename: G__typename);

  factory GRefinedNestedSelectionData_hero__unknown.fromJson(
      Map<String, dynamic> json) {
    return GRefinedNestedSelectionData_hero__unknown(
      id: (json['id'] as String),
      friendsConnection:
          GRefinedNestedSelectionData_hero_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GRefinedNestedSelectionData_hero__unknown copyWith({
    String? id,
    GRefinedNestedSelectionData_hero_friendsConnection? friendsConnection,
    String? G__typename,
  }) {
    return GRefinedNestedSelectionData_hero__unknown(
      id: id ?? this.id,
      friendsConnection: friendsConnection ?? this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedNestedSelectionData_hero__unknown &&
            id == other.id &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedNestedSelectionData_hero__unknown(id: $id, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GRefinedPolymorphicSelectionData {
  const GRefinedPolymorphicSelectionData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GRefinedPolymorphicSelectionData.fromJson(Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData(
      hero: json['hero'] == null
          ? null
          : GRefinedPolymorphicSelectionData_hero.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GRefinedPolymorphicSelectionData_hero? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GRefinedPolymorphicSelectionData copyWith({
    GRefinedPolymorphicSelectionData_hero? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GRefinedPolymorphicSelectionData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData(hero: $hero, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GRefinedPolymorphicSelectionData_hero {
  GRefinedPolymorphicSelectionData_hero({
    List<GRefinedPolymorphicSelectionData_hero_friends?>? friends,
    required this.G__typename,
  }) : friends = friends == null ? null : List.unmodifiable(friends);

  factory GRefinedPolymorphicSelectionData_hero.fromJson(
      Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GRefinedPolymorphicSelectionData_hero__asHuman.fromJson(json);
      default:
        return GRefinedPolymorphicSelectionData_hero__unknown.fromJson(json);
    }
  }

  final List<GRefinedPolymorphicSelectionData_hero_friends?>? friends;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$friendsValue = this.friends;
    _$result['friends'] = _$friendsValue == null
        ? null
        : _$friendsValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GRefinedPolymorphicSelectionData_heroWhenExtension
    on GRefinedPolymorphicSelectionData_hero {
  _T when<_T>({
    required _T Function(GRefinedPolymorphicSelectionData_hero__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GRefinedPolymorphicSelectionData_hero__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GRefinedPolymorphicSelectionData_hero__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GRefinedPolymorphicSelectionData_hero__asHuman);
      default:
        return orElse();
    }
  }
}

/// A character from the Star Wars universe.
sealed class GRefinedPolymorphicSelectionData_hero_friends {
  const GRefinedPolymorphicSelectionData_hero_friends({
    required this.name,
    required this.G__typename,
  });

  factory GRefinedPolymorphicSelectionData_hero_friends.fromJson(
      Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Droid':
        return GRefinedPolymorphicSelectionData_hero_friends__asDroid.fromJson(
            json);
      default:
        return GRefinedPolymorphicSelectionData_hero_friends__unknown.fromJson(
            json);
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

extension GRefinedPolymorphicSelectionData_hero_friendsWhenExtension
    on GRefinedPolymorphicSelectionData_hero_friends {
  _T when<_T>({
    required _T Function(GRefinedPolymorphicSelectionData_hero_friends__asDroid)
        droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Droid':
        return droid(
            this as GRefinedPolymorphicSelectionData_hero_friends__asDroid);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GRefinedPolymorphicSelectionData_hero_friends__asDroid)? droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Droid':
        return droid == null
            ? orElse()
            : droid(
                this as GRefinedPolymorphicSelectionData_hero_friends__asDroid);
      default:
        return orElse();
    }
  }
}

class GRefinedPolymorphicSelectionData_hero_friends__asDroid
    extends GRefinedPolymorphicSelectionData_hero_friends {
  GRefinedPolymorphicSelectionData_hero_friends__asDroid({
    required String name,
    String G__typename = 'Droid',
    this.primaryFunction,
  }) : super(name: name, G__typename: G__typename);

  factory GRefinedPolymorphicSelectionData_hero_friends__asDroid.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero_friends__asDroid(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
      primaryFunction: json['primaryFunction'] == null
          ? null
          : (json['primaryFunction'] as String),
    );
  }

  final String? primaryFunction;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$primaryFunctionValue = this.primaryFunction;
    _$result['primaryFunction'] =
        _$primaryFunctionValue == null ? null : _$primaryFunctionValue;
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero_friends__asDroid copyWith({
    String? name,
    String? G__typename,
    String? primaryFunction,
    bool primaryFunctionIsSet = false,
  }) {
    return GRefinedPolymorphicSelectionData_hero_friends__asDroid(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
      primaryFunction: primaryFunction != null || primaryFunctionIsSet
          ? primaryFunction
          : this.primaryFunction,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero_friends__asDroid &&
            runtimeType == other.runtimeType &&
            name == other.name &&
            G__typename == other.G__typename &&
            primaryFunction == other.primaryFunction);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename, primaryFunction);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero_friends__asDroid(name: $name, G__typename: $G__typename, primaryFunction: $primaryFunction)';
  }
}

/// A character from the Star Wars universe.
class GRefinedPolymorphicSelectionData_hero_friends__unknown
    extends GRefinedPolymorphicSelectionData_hero_friends {
  GRefinedPolymorphicSelectionData_hero_friends__unknown({
    required String name,
    required String G__typename,
  }) : super(name: name, G__typename: G__typename);

  factory GRefinedPolymorphicSelectionData_hero_friends__unknown.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero_friends__unknown(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero_friends__unknown copyWith({
    String? name,
    String? G__typename,
  }) {
    return GRefinedPolymorphicSelectionData_hero_friends__unknown(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero_friends__unknown &&
            runtimeType == other.runtimeType &&
            name == other.name &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero_friends__unknown(name: $name, G__typename: $G__typename)';
  }
}

class GRefinedPolymorphicSelectionData_hero__asHuman
    extends GRefinedPolymorphicSelectionData_hero {
  GRefinedPolymorphicSelectionData_hero__asHuman({
    List<GRefinedPolymorphicSelectionData_hero__asHuman_friends?>? friends,
    String G__typename = 'Human',
  })  : friends = friends == null ? null : List.unmodifiable(friends),
        super(friends: friends, G__typename: G__typename);

  factory GRefinedPolymorphicSelectionData_hero__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero__asHuman(
      friends: json['friends'] == null
          ? null
          : List<GRefinedPolymorphicSelectionData_hero__asHuman_friends?>.unmodifiable(
              (json['friends'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GRefinedPolymorphicSelectionData_hero__asHuman_friends
                          .fromJson((_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  final List<GRefinedPolymorphicSelectionData_hero__asHuman_friends?>? friends;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$friendsValue = this.friends;
    _$result['friends'] = _$friendsValue == null
        ? null
        : _$friendsValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero__asHuman copyWith({
    List<GRefinedPolymorphicSelectionData_hero__asHuman_friends?>? friends,
    bool friendsIsSet = false,
    String? G__typename,
  }) {
    return GRefinedPolymorphicSelectionData_hero__asHuman(
      friends: friends != null || friendsIsSet ? friends : this.friends,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero__asHuman &&
            _gqlUtils.listEquals(friends, other.friends) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(friends), G__typename);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero__asHuman(friends: $friends, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GRefinedPolymorphicSelectionData_hero__asHuman_friends
    implements GRefinedPolymorphicSelectionData_hero_friends {
  const GRefinedPolymorphicSelectionData_hero__asHuman_friends({
    required this.id,
    required this.G__typename,
    required this.name,
  });

  factory GRefinedPolymorphicSelectionData_hero__asHuman_friends.fromJson(
      Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman
            .fromJson(json);
      case 'Droid':
        return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid
            .fromJson(json);
      default:
        return GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown
            .fromJson(json);
    }
  }

  final String id;

  final String G__typename;

  final String name;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    _$result['__typename'] = this.G__typename;
    _$result['name'] = this.name;
    return _$result;
  }
}

extension GRefinedPolymorphicSelectionData_hero__asHuman_friendsWhenExtension
    on GRefinedPolymorphicSelectionData_hero__asHuman_friends {
  _T when<_T>({
    required _T Function(
            GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman)
        human,
    required _T Function(
            GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid)
        droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this
            as GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman);
      case 'Droid':
        return droid(this
            as GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(
            GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman)?
        human,
    _T Function(
            GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid)?
        droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this
                as GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman);
      case 'Droid':
        return droid == null
            ? orElse()
            : droid(this
                as GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid);
      default:
        return orElse();
    }
  }
}

class GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman
    extends GRefinedPolymorphicSelectionData_hero__asHuman_friends
    implements GRefinedPolymorphicSelectionData_hero_friends__unknown {
  GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman({
    required String id,
    String G__typename = 'Human',
    required String name,
    this.homePlanet,
  }) : super(id: id, G__typename: G__typename, name: name);

  factory GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman(
      id: (json['id'] as String),
      G__typename: (json['__typename'] as String),
      name: (json['name'] as String),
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

  GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman copyWith({
    String? id,
    String? G__typename,
    String? name,
    String? homePlanet,
    bool homePlanetIsSet = false,
  }) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman(
      id: id ?? this.id,
      G__typename: G__typename ?? this.G__typename,
      name: name ?? this.name,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            G__typename == other.G__typename &&
            name == other.name &&
            homePlanet == other.homePlanet);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, G__typename, name, homePlanet);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero__asHuman_friends__asHuman(id: $id, G__typename: $G__typename, name: $name, homePlanet: $homePlanet)';
  }
}

class GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid
    extends GRefinedPolymorphicSelectionData_hero__asHuman_friends
    implements GRefinedPolymorphicSelectionData_hero_friends__asDroid {
  GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid({
    required String id,
    String G__typename = 'Droid',
    required String name,
    this.primaryFunction,
  }) : super(id: id, G__typename: G__typename, name: name);

  factory GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid(
      id: (json['id'] as String),
      G__typename: (json['__typename'] as String),
      name: (json['name'] as String),
      primaryFunction: json['primaryFunction'] == null
          ? null
          : (json['primaryFunction'] as String),
    );
  }

  final String? primaryFunction;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$primaryFunctionValue = this.primaryFunction;
    _$result['primaryFunction'] =
        _$primaryFunctionValue == null ? null : _$primaryFunctionValue;
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid copyWith({
    String? id,
    String? G__typename,
    String? name,
    String? primaryFunction,
    bool primaryFunctionIsSet = false,
  }) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid(
      id: id ?? this.id,
      G__typename: G__typename ?? this.G__typename,
      name: name ?? this.name,
      primaryFunction: primaryFunction != null || primaryFunctionIsSet
          ? primaryFunction
          : this.primaryFunction,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            G__typename == other.G__typename &&
            name == other.name &&
            primaryFunction == other.primaryFunction);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, G__typename, name, primaryFunction);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero__asHuman_friends__asDroid(id: $id, G__typename: $G__typename, name: $name, primaryFunction: $primaryFunction)';
  }
}

/// A character from the Star Wars universe.
class GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown
    extends GRefinedPolymorphicSelectionData_hero__asHuman_friends
    implements GRefinedPolymorphicSelectionData_hero_friends__unknown {
  GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown({
    required String id,
    required String G__typename,
    required String name,
  }) : super(id: id, G__typename: G__typename, name: name);

  factory GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown(
      id: (json['id'] as String),
      G__typename: (json['__typename'] as String),
      name: (json['name'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown copyWith({
    String? id,
    String? G__typename,
    String? name,
  }) {
    return GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown(
      id: id ?? this.id,
      G__typename: G__typename ?? this.G__typename,
      name: name ?? this.name,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            G__typename == other.G__typename &&
            name == other.name);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, G__typename, name);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero__asHuman_friends__unknown(id: $id, G__typename: $G__typename, name: $name)';
  }
}

/// A character from the Star Wars universe.
class GRefinedPolymorphicSelectionData_hero__unknown
    extends GRefinedPolymorphicSelectionData_hero {
  GRefinedPolymorphicSelectionData_hero__unknown({
    List<GRefinedPolymorphicSelectionData_hero_friends?>? friends,
    required String G__typename,
  }) : super(friends: friends, G__typename: G__typename);

  factory GRefinedPolymorphicSelectionData_hero__unknown.fromJson(
      Map<String, dynamic> json) {
    return GRefinedPolymorphicSelectionData_hero__unknown(
      friends: json['friends'] == null
          ? null
          : List<GRefinedPolymorphicSelectionData_hero_friends?>.unmodifiable(
              (json['friends'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GRefinedPolymorphicSelectionData_hero_friends.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GRefinedPolymorphicSelectionData_hero__unknown copyWith({
    List<GRefinedPolymorphicSelectionData_hero_friends?>? friends,
    bool friendsIsSet = false,
    String? G__typename,
  }) {
    return GRefinedPolymorphicSelectionData_hero__unknown(
      friends: friends != null || friendsIsSet ? friends : this.friends,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedPolymorphicSelectionData_hero__unknown &&
            _gqlUtils.listEquals(friends, other.friends) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(friends), G__typename);
  }

  @override
  String toString() {
    return 'GRefinedPolymorphicSelectionData_hero__unknown(friends: $friends, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GRefinedFragmentSelectionData {
  const GRefinedFragmentSelectionData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GRefinedFragmentSelectionData.fromJson(Map<String, dynamic> json) {
    return GRefinedFragmentSelectionData(
      hero: json['hero'] == null
          ? null
          : GHeroWithConnectionData.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GHeroWithConnectionData? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GRefinedFragmentSelectionData copyWith({
    GHeroWithConnectionData? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GRefinedFragmentSelectionData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GRefinedFragmentSelectionData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GRefinedFragmentSelectionData(hero: $hero, G__typename: $G__typename)';
  }
}
