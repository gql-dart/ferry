// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.schema.gql.dart'
    as _i1;
import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

abstract class GHumanDetails {
  String get name;
  List<_i1.GEpisode?> get appearsIn;
  GHumanDetails_friendsConnection get friendsConnection;
  String get G__typename;
}

abstract class GHumanDetails_friendsConnection {
  GHumanDetails_friendsConnection_pageInfo get pageInfo;
  String get G__typename;
}

abstract class GHumanDetails_friendsConnection_pageInfo {
  bool get hasNextPage;
  String get G__typename;
}

class GHumanDetailsData implements GHumanDetails {
  GHumanDetailsData({
    required this.name,
    required List<_i1.GEpisode?> appearsIn,
    required this.friendsConnection,
    this.G__typename = 'Human',
  }) : appearsIn = List.unmodifiable(appearsIn);

  factory GHumanDetailsData.fromJson(Map<String, dynamic> json) {
    return GHumanDetailsData(
      name: (json['name'] as String),
      appearsIn: List<_i1.GEpisode?>.unmodifiable(
          (json['appearsIn'] as List<dynamic>)
              .map((_$e) =>
                  _$e == null ? null : _i1.GEpisode.fromJson((_$e as String)))
              .toList()),
      friendsConnection: GHumanDetailsData_friendsConnection.fromJson(
          (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final String name;

  final List<_i1.GEpisode?> appearsIn;

  final GHumanDetailsData_friendsConnection friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['name'] = this.name;
    _$result['appearsIn'] =
        this.appearsIn.map((_$e) => _$e == null ? null : _$e.toJson()).toList();
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHumanDetailsData copyWith({
    String? name,
    List<_i1.GEpisode?>? appearsIn,
    GHumanDetailsData_friendsConnection? friendsConnection,
    String? G__typename,
  }) {
    return GHumanDetailsData(
      name: name ?? this.name,
      appearsIn: appearsIn ?? this.appearsIn,
      friendsConnection: friendsConnection ?? this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHumanDetailsData &&
            name == other.name &&
            _gqlUtils.listEquals(appearsIn, other.appearsIn) &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, _gqlUtils.listHash(appearsIn),
        friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GHumanDetailsData(name: $name, appearsIn: $appearsIn, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GHumanDetailsData_friendsConnection
    implements GHumanDetails_friendsConnection {
  const GHumanDetailsData_friendsConnection({
    required this.pageInfo,
    this.G__typename = 'FriendsConnection',
  });

  factory GHumanDetailsData_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GHumanDetailsData_friendsConnection(
      pageInfo: GHumanDetailsData_friendsConnection_pageInfo.fromJson(
          (json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GHumanDetailsData_friendsConnection_pageInfo pageInfo;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['pageInfo'] = this.pageInfo.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHumanDetailsData_friendsConnection copyWith({
    GHumanDetailsData_friendsConnection_pageInfo? pageInfo,
    String? G__typename,
  }) {
    return GHumanDetailsData_friendsConnection(
      pageInfo: pageInfo ?? this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHumanDetailsData_friendsConnection &&
            pageInfo == other.pageInfo &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, pageInfo, G__typename);
  }

  @override
  String toString() {
    return 'GHumanDetailsData_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename)';
  }
}

class GHumanDetailsData_friendsConnection_pageInfo
    implements GHumanDetails_friendsConnection_pageInfo {
  const GHumanDetailsData_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GHumanDetailsData_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GHumanDetailsData_friendsConnection_pageInfo(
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

  GHumanDetailsData_friendsConnection_pageInfo copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GHumanDetailsData_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHumanDetailsData_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GHumanDetailsData_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}

abstract class GHumanName {
  String get name;
  String get G__typename;
}

class GHumanNameData implements GHumanName {
  const GHumanNameData({
    required this.name,
    this.G__typename = 'Human',
  });

  factory GHumanNameData.fromJson(Map<String, dynamic> json) {
    return GHumanNameData(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  final String name;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['name'] = this.name;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GHumanNameData copyWith({
    String? name,
    String? G__typename,
  }) {
    return GHumanNameData(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHumanNameData &&
            name == other.name &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename);
  }

  @override
  String toString() {
    return 'GHumanNameData(name: $name, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GConditionalSpreadData {
  const GConditionalSpreadData({
    this.human,
    this.G__typename = 'Query',
  });

  factory GConditionalSpreadData.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadData(
      human: json['human'] == null
          ? null
          : GConditionalSpreadData_human.fromJson(
              (json['human'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GConditionalSpreadData_human? human;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$humanValue = this.human;
    _$result['human'] = _$humanValue == null ? null : _$humanValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadData copyWith({
    GConditionalSpreadData_human? human,
    bool humanIsSet = false,
    String? G__typename,
  }) {
    return GConditionalSpreadData(
      human: human != null || humanIsSet ? human : this.human,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadData &&
            human == other.human &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, human, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadData(human: $human, G__typename: $G__typename)';
  }
}

class GConditionalSpreadData_human {
  GConditionalSpreadData_human({
    required this.id,
    this.name,
    List<_i1.GEpisode?>? appearsIn,
    this.friendsConnection,
    this.G__typename = 'Human',
  }) : appearsIn = appearsIn == null ? null : List.unmodifiable(appearsIn);

  factory GConditionalSpreadData_human.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadData_human(
      id: (json['id'] as String),
      name: json['name'] == null ? null : (json['name'] as String),
      appearsIn: json['appearsIn'] == null
          ? null
          : List<_i1.GEpisode?>.unmodifiable((json['appearsIn']
                  as List<dynamic>)
              .map((_$e) =>
                  _$e == null ? null : _i1.GEpisode.fromJson((_$e as String)))
              .toList()),
      friendsConnection: json['friendsConnection'] == null
          ? null
          : GConditionalSpreadData_human_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final String id;

  final String? name;

  final List<_i1.GEpisode?>? appearsIn;

  final GConditionalSpreadData_human_friendsConnection? friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    final _$nameValue = this.name;
    _$result['name'] = _$nameValue == null ? null : _$nameValue;
    final _$appearsInValue = this.appearsIn;
    _$result['appearsIn'] = _$appearsInValue == null
        ? null
        : _$appearsInValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    final _$friendsConnectionValue = this.friendsConnection;
    _$result['friendsConnection'] = _$friendsConnectionValue == null
        ? null
        : _$friendsConnectionValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadData_human copyWith({
    String? id,
    String? name,
    bool nameIsSet = false,
    List<_i1.GEpisode?>? appearsIn,
    bool appearsInIsSet = false,
    GConditionalSpreadData_human_friendsConnection? friendsConnection,
    bool friendsConnectionIsSet = false,
    String? G__typename,
  }) {
    return GConditionalSpreadData_human(
      id: id ?? this.id,
      name: name != null || nameIsSet ? name : this.name,
      appearsIn:
          appearsIn != null || appearsInIsSet ? appearsIn : this.appearsIn,
      friendsConnection: friendsConnection != null || friendsConnectionIsSet
          ? friendsConnection
          : this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadData_human &&
            id == other.id &&
            name == other.name &&
            _gqlUtils.listEquals(appearsIn, other.appearsIn) &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, id, name, _gqlUtils.listHash(appearsIn),
        friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadData_human(id: $id, name: $name, appearsIn: $appearsIn, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GConditionalSpreadData_human_friendsConnection {
  const GConditionalSpreadData_human_friendsConnection({
    required this.pageInfo,
    this.G__typename = 'FriendsConnection',
  });

  factory GConditionalSpreadData_human_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GConditionalSpreadData_human_friendsConnection(
      pageInfo:
          GConditionalSpreadData_human_friendsConnection_pageInfo.fromJson(
              (json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GConditionalSpreadData_human_friendsConnection_pageInfo pageInfo;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['pageInfo'] = this.pageInfo.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadData_human_friendsConnection copyWith({
    GConditionalSpreadData_human_friendsConnection_pageInfo? pageInfo,
    String? G__typename,
  }) {
    return GConditionalSpreadData_human_friendsConnection(
      pageInfo: pageInfo ?? this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadData_human_friendsConnection &&
            pageInfo == other.pageInfo &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, pageInfo, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadData_human_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename)';
  }
}

class GConditionalSpreadData_human_friendsConnection_pageInfo {
  const GConditionalSpreadData_human_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GConditionalSpreadData_human_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GConditionalSpreadData_human_friendsConnection_pageInfo(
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

  GConditionalSpreadData_human_friendsConnection_pageInfo copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GConditionalSpreadData_human_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadData_human_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadData_human_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GConditionalSpreadOnlyData {
  const GConditionalSpreadOnlyData({
    this.human,
    this.G__typename = 'Query',
  });

  factory GConditionalSpreadOnlyData.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadOnlyData(
      human: json['human'] == null
          ? null
          : GConditionalSpreadOnlyData_human.fromJson(
              (json['human'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GConditionalSpreadOnlyData_human? human;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$humanValue = this.human;
    _$result['human'] = _$humanValue == null ? null : _$humanValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadOnlyData copyWith({
    GConditionalSpreadOnlyData_human? human,
    bool humanIsSet = false,
    String? G__typename,
  }) {
    return GConditionalSpreadOnlyData(
      human: human != null || humanIsSet ? human : this.human,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadOnlyData &&
            human == other.human &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, human, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadOnlyData(human: $human, G__typename: $G__typename)';
  }
}

class GConditionalSpreadOnlyData_human {
  GConditionalSpreadOnlyData_human({
    this.name,
    List<_i1.GEpisode?>? appearsIn,
    this.friendsConnection,
    this.G__typename = 'Human',
  }) : appearsIn = appearsIn == null ? null : List.unmodifiable(appearsIn);

  factory GConditionalSpreadOnlyData_human.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadOnlyData_human(
      name: json['name'] == null ? null : (json['name'] as String),
      appearsIn: json['appearsIn'] == null
          ? null
          : List<_i1.GEpisode?>.unmodifiable((json['appearsIn']
                  as List<dynamic>)
              .map((_$e) =>
                  _$e == null ? null : _i1.GEpisode.fromJson((_$e as String)))
              .toList()),
      friendsConnection: json['friendsConnection'] == null
          ? null
          : GConditionalSpreadOnlyData_human_friendsConnection.fromJson(
              (json['friendsConnection'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final String? name;

  final List<_i1.GEpisode?>? appearsIn;

  final GConditionalSpreadOnlyData_human_friendsConnection? friendsConnection;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$nameValue = this.name;
    _$result['name'] = _$nameValue == null ? null : _$nameValue;
    final _$appearsInValue = this.appearsIn;
    _$result['appearsIn'] = _$appearsInValue == null
        ? null
        : _$appearsInValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    final _$friendsConnectionValue = this.friendsConnection;
    _$result['friendsConnection'] = _$friendsConnectionValue == null
        ? null
        : _$friendsConnectionValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadOnlyData_human copyWith({
    String? name,
    bool nameIsSet = false,
    List<_i1.GEpisode?>? appearsIn,
    bool appearsInIsSet = false,
    GConditionalSpreadOnlyData_human_friendsConnection? friendsConnection,
    bool friendsConnectionIsSet = false,
    String? G__typename,
  }) {
    return GConditionalSpreadOnlyData_human(
      name: name != null || nameIsSet ? name : this.name,
      appearsIn:
          appearsIn != null || appearsInIsSet ? appearsIn : this.appearsIn,
      friendsConnection: friendsConnection != null || friendsConnectionIsSet
          ? friendsConnection
          : this.friendsConnection,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadOnlyData_human &&
            name == other.name &&
            _gqlUtils.listEquals(appearsIn, other.appearsIn) &&
            friendsConnection == other.friendsConnection &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, _gqlUtils.listHash(appearsIn),
        friendsConnection, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadOnlyData_human(name: $name, appearsIn: $appearsIn, friendsConnection: $friendsConnection, G__typename: $G__typename)';
  }
}

class GConditionalSpreadOnlyData_human_friendsConnection {
  const GConditionalSpreadOnlyData_human_friendsConnection({
    required this.pageInfo,
    this.G__typename = 'FriendsConnection',
  });

  factory GConditionalSpreadOnlyData_human_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GConditionalSpreadOnlyData_human_friendsConnection(
      pageInfo:
          GConditionalSpreadOnlyData_human_friendsConnection_pageInfo.fromJson(
              (json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GConditionalSpreadOnlyData_human_friendsConnection_pageInfo pageInfo;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['pageInfo'] = this.pageInfo.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalSpreadOnlyData_human_friendsConnection copyWith({
    GConditionalSpreadOnlyData_human_friendsConnection_pageInfo? pageInfo,
    String? G__typename,
  }) {
    return GConditionalSpreadOnlyData_human_friendsConnection(
      pageInfo: pageInfo ?? this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadOnlyData_human_friendsConnection &&
            pageInfo == other.pageInfo &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, pageInfo, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadOnlyData_human_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename)';
  }
}

class GConditionalSpreadOnlyData_human_friendsConnection_pageInfo {
  const GConditionalSpreadOnlyData_human_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GConditionalSpreadOnlyData_human_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GConditionalSpreadOnlyData_human_friendsConnection_pageInfo(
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

  GConditionalSpreadOnlyData_human_friendsConnection_pageInfo copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GConditionalSpreadOnlyData_human_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadOnlyData_human_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalSpreadOnlyData_human_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GConditionalInlineFragmentData {
  const GConditionalInlineFragmentData({
    this.hero,
    this.G__typename = 'Query',
  });

  factory GConditionalInlineFragmentData.fromJson(Map<String, dynamic> json) {
    return GConditionalInlineFragmentData(
      hero: json['hero'] == null
          ? null
          : GConditionalInlineFragmentData_hero.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GConditionalInlineFragmentData_hero? hero;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalInlineFragmentData copyWith({
    GConditionalInlineFragmentData_hero? hero,
    bool heroIsSet = false,
    String? G__typename,
  }) {
    return GConditionalInlineFragmentData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalInlineFragmentData &&
            hero == other.hero &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalInlineFragmentData(hero: $hero, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GConditionalInlineFragmentData_hero {
  const GConditionalInlineFragmentData_hero({
    required this.id,
    this.name,
    required this.G__typename,
  });

  factory GConditionalInlineFragmentData_hero.fromJson(
      Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Droid':
        return GConditionalInlineFragmentData_hero__asDroid.fromJson(json);
      default:
        return GConditionalInlineFragmentData_hero__unknown.fromJson(json);
    }
  }

  final String id;

  final String? name;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['id'] = this.id;
    final _$nameValue = this.name;
    _$result['name'] = _$nameValue == null ? null : _$nameValue;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GConditionalInlineFragmentData_heroWhenExtension
    on GConditionalInlineFragmentData_hero {
  _T when<_T>({
    required _T Function(GConditionalInlineFragmentData_hero__asDroid) droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Droid':
        return droid(this as GConditionalInlineFragmentData_hero__asDroid);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GConditionalInlineFragmentData_hero__asDroid)? droid,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Droid':
        return droid == null
            ? orElse()
            : droid(this as GConditionalInlineFragmentData_hero__asDroid);
      default:
        return orElse();
    }
  }
}

class GConditionalInlineFragmentData_hero__asDroid
    extends GConditionalInlineFragmentData_hero {
  GConditionalInlineFragmentData_hero__asDroid({
    required String id,
    String? name,
    String G__typename = 'Droid',
    List<_i1.GEpisode?>? appearsIn,
  })  : appearsIn = appearsIn == null ? null : List.unmodifiable(appearsIn),
        super(id: id, name: name, G__typename: G__typename);

  factory GConditionalInlineFragmentData_hero__asDroid.fromJson(
      Map<String, dynamic> json) {
    return GConditionalInlineFragmentData_hero__asDroid(
      id: (json['id'] as String),
      name: json['name'] == null ? null : (json['name'] as String),
      G__typename: (json['__typename'] as String),
      appearsIn: json['appearsIn'] == null
          ? null
          : List<_i1.GEpisode?>.unmodifiable((json['appearsIn']
                  as List<dynamic>)
              .map((_$e) =>
                  _$e == null ? null : _i1.GEpisode.fromJson((_$e as String)))
              .toList()),
    );
  }

  final List<_i1.GEpisode?>? appearsIn;

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    final _$appearsInValue = this.appearsIn;
    _$result['appearsIn'] = _$appearsInValue == null
        ? null
        : _$appearsInValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    return _$result;
  }

  GConditionalInlineFragmentData_hero__asDroid copyWith({
    String? id,
    String? name,
    bool nameIsSet = false,
    String? G__typename,
    List<_i1.GEpisode?>? appearsIn,
    bool appearsInIsSet = false,
  }) {
    return GConditionalInlineFragmentData_hero__asDroid(
      id: id ?? this.id,
      name: name != null || nameIsSet ? name : this.name,
      G__typename: G__typename ?? this.G__typename,
      appearsIn:
          appearsIn != null || appearsInIsSet ? appearsIn : this.appearsIn,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalInlineFragmentData_hero__asDroid &&
            id == other.id &&
            name == other.name &&
            G__typename == other.G__typename &&
            _gqlUtils.listEquals(appearsIn, other.appearsIn));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, id, name, G__typename, _gqlUtils.listHash(appearsIn));
  }

  @override
  String toString() {
    return 'GConditionalInlineFragmentData_hero__asDroid(id: $id, name: $name, G__typename: $G__typename, appearsIn: $appearsIn)';
  }
}

/// A character from the Star Wars universe.
class GConditionalInlineFragmentData_hero__unknown
    extends GConditionalInlineFragmentData_hero {
  GConditionalInlineFragmentData_hero__unknown({
    required String id,
    String? name,
    required String G__typename,
  }) : super(id: id, name: name, G__typename: G__typename);

  factory GConditionalInlineFragmentData_hero__unknown.fromJson(
      Map<String, dynamic> json) {
    return GConditionalInlineFragmentData_hero__unknown(
      id: (json['id'] as String),
      name: json['name'] == null ? null : (json['name'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GConditionalInlineFragmentData_hero__unknown copyWith({
    String? id,
    String? name,
    bool nameIsSet = false,
    String? G__typename,
  }) {
    return GConditionalInlineFragmentData_hero__unknown(
      id: id ?? this.id,
      name: name != null || nameIsSet ? name : this.name,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalInlineFragmentData_hero__unknown &&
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
    return 'GConditionalInlineFragmentData_hero__unknown(id: $id, name: $name, G__typename: $G__typename)';
  }
}

/// The query type for the schema.
class GConditionalAndUnconditionalFieldData {
  const GConditionalAndUnconditionalFieldData({
    this.human,
    this.G__typename = 'Query',
  });

  factory GConditionalAndUnconditionalFieldData.fromJson(
      Map<String, dynamic> json) {
    return GConditionalAndUnconditionalFieldData(
      human: json['human'] == null
          ? null
          : GConditionalAndUnconditionalFieldData_human.fromJson(
              (json['human'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  final GConditionalAndUnconditionalFieldData_human? human;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$humanValue = this.human;
    _$result['human'] = _$humanValue == null ? null : _$humanValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GConditionalAndUnconditionalFieldData copyWith({
    GConditionalAndUnconditionalFieldData_human? human,
    bool humanIsSet = false,
    String? G__typename,
  }) {
    return GConditionalAndUnconditionalFieldData(
      human: human != null || humanIsSet ? human : this.human,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalAndUnconditionalFieldData &&
            human == other.human &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, human, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalAndUnconditionalFieldData(human: $human, G__typename: $G__typename)';
  }
}

class GConditionalAndUnconditionalFieldData_human implements GHumanName {
  const GConditionalAndUnconditionalFieldData_human({
    required this.name,
    this.G__typename = 'Human',
    required this.friendsConnection,
  });

  factory GConditionalAndUnconditionalFieldData_human.fromJson(
      Map<String, dynamic> json) {
    return GConditionalAndUnconditionalFieldData_human(
      name: (json['name'] as String),
      G__typename: (json['__typename'] as String),
      friendsConnection:
          GConditionalAndUnconditionalFieldData_human_friendsConnection
              .fromJson((json['friendsConnection'] as Map<String, dynamic>)),
    );
  }

  final String name;

  final String G__typename;

  final GConditionalAndUnconditionalFieldData_human_friendsConnection
      friendsConnection;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['name'] = this.name;
    _$result['__typename'] = this.G__typename;
    _$result['friendsConnection'] = this.friendsConnection.toJson();
    return _$result;
  }

  GConditionalAndUnconditionalFieldData_human copyWith({
    String? name,
    String? G__typename,
    GConditionalAndUnconditionalFieldData_human_friendsConnection?
        friendsConnection,
  }) {
    return GConditionalAndUnconditionalFieldData_human(
      name: name ?? this.name,
      G__typename: G__typename ?? this.G__typename,
      friendsConnection: friendsConnection ?? this.friendsConnection,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalAndUnconditionalFieldData_human &&
            name == other.name &&
            G__typename == other.G__typename &&
            friendsConnection == other.friendsConnection);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, name, G__typename, friendsConnection);
  }

  @override
  String toString() {
    return 'GConditionalAndUnconditionalFieldData_human(name: $name, G__typename: $G__typename, friendsConnection: $friendsConnection)';
  }
}

class GConditionalAndUnconditionalFieldData_human_friendsConnection {
  const GConditionalAndUnconditionalFieldData_human_friendsConnection({
    this.pageInfo,
    this.G__typename = 'FriendsConnection',
    this.totalCount,
  });

  factory GConditionalAndUnconditionalFieldData_human_friendsConnection.fromJson(
      Map<String, dynamic> json) {
    return GConditionalAndUnconditionalFieldData_human_friendsConnection(
      pageInfo: json['pageInfo'] == null
          ? null
          : GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo
              .fromJson((json['pageInfo'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
      totalCount:
          json['totalCount'] == null ? null : (json['totalCount'] as int),
    );
  }

  final GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo?
      pageInfo;

  final String G__typename;

  final int? totalCount;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$pageInfoValue = this.pageInfo;
    _$result['pageInfo'] =
        _$pageInfoValue == null ? null : _$pageInfoValue.toJson();
    _$result['__typename'] = this.G__typename;
    final _$totalCountValue = this.totalCount;
    _$result['totalCount'] =
        _$totalCountValue == null ? null : _$totalCountValue;
    return _$result;
  }

  GConditionalAndUnconditionalFieldData_human_friendsConnection copyWith({
    GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo?
        pageInfo,
    bool pageInfoIsSet = false,
    String? G__typename,
    int? totalCount,
    bool totalCountIsSet = false,
  }) {
    return GConditionalAndUnconditionalFieldData_human_friendsConnection(
      pageInfo: pageInfo != null || pageInfoIsSet ? pageInfo : this.pageInfo,
      G__typename: G__typename ?? this.G__typename,
      totalCount:
          totalCount != null || totalCountIsSet ? totalCount : this.totalCount,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalAndUnconditionalFieldData_human_friendsConnection &&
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
    return 'GConditionalAndUnconditionalFieldData_human_friendsConnection(pageInfo: $pageInfo, G__typename: $G__typename, totalCount: $totalCount)';
  }
}

class GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo {
  const GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo({
    required this.hasNextPage,
    this.G__typename = 'PageInfo',
  });

  factory GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo.fromJson(
      Map<String, dynamic> json) {
    return GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo(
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

  GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo
      copyWith({
    bool? hasNextPage,
    String? G__typename,
  }) {
    return GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo(
      hasNextPage: hasNextPage ?? this.hasNextPage,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo &&
            hasNextPage == other.hasNextPage &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hasNextPage, G__typename);
  }

  @override
  String toString() {
    return 'GConditionalAndUnconditionalFieldData_human_friendsConnection_pageInfo(hasNextPage: $hasNextPage, G__typename: $G__typename)';
  }
}
