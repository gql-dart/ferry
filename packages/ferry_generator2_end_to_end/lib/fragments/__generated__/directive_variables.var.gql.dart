// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

class GDirectiveVariablesVars {
  const GDirectiveVariablesVars({
    required this.withName,
    required this.skipFriends,
  });

  factory GDirectiveVariablesVars.fromJson(Map<String, dynamic> json) {
    return GDirectiveVariablesVars(
      withName: (json['withName'] as bool),
      skipFriends: (json['skipFriends'] as bool),
    );
  }

  final bool withName;

  final bool skipFriends;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$withNameValue = this.withName;
    _$result['withName'] = _$withNameValue;
    final _$skipFriendsValue = this.skipFriends;
    _$result['skipFriends'] = _$skipFriendsValue;
    return _$result;
  }

  GDirectiveVariablesVars copyWith({
    bool? withName,
    bool? skipFriends,
  }) {
    return GDirectiveVariablesVars(
      withName: withName ?? this.withName,
      skipFriends: skipFriends ?? this.skipFriends,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GDirectiveVariablesVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GDirectiveVariablesVars(withName: $withName, skipFriends: $skipFriends)';
  }
}

class GHeroWithDirectivesVars {
  const GHeroWithDirectivesVars({
    required this.withName,
    required this.skipFriends,
  });

  factory GHeroWithDirectivesVars.fromJson(Map<String, dynamic> json) {
    return GHeroWithDirectivesVars(
      withName: (json['withName'] as bool),
      skipFriends: (json['skipFriends'] as bool),
    );
  }

  final bool withName;

  final bool skipFriends;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$withNameValue = this.withName;
    _$result['withName'] = _$withNameValue;
    final _$skipFriendsValue = this.skipFriends;
    _$result['skipFriends'] = _$skipFriendsValue;
    return _$result;
  }

  GHeroWithDirectivesVars copyWith({
    bool? withName,
    bool? skipFriends,
  }) {
    return GHeroWithDirectivesVars(
      withName: withName ?? this.withName,
      skipFriends: skipFriends ?? this.skipFriends,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GHeroWithDirectivesVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GHeroWithDirectivesVars(withName: $withName, skipFriends: $skipFriends)';
  }
}
