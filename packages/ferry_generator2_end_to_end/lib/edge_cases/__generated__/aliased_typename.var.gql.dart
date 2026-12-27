// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

class GAliasedTypenameVars {
  const GAliasedTypenameVars({required this.withType});

  factory GAliasedTypenameVars.fromJson(Map<String, dynamic> json) {
    return GAliasedTypenameVars(withType: (json['withType'] as bool));
  }

  final bool withType;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$withTypeValue = this.withType;
    _$result['withType'] = _$withTypeValue;
    return _$result;
  }

  GAliasedTypenameVars copyWith({bool? withType}) {
    return GAliasedTypenameVars(withType: withType ?? this.withType);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GAliasedTypenameVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GAliasedTypenameVars(withType: $withType)';
  }
}
