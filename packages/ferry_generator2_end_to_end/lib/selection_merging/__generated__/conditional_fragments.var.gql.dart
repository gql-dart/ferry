// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

class GConditionalSpreadVars {
  const GConditionalSpreadVars({required this.details});

  factory GConditionalSpreadVars.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadVars(details: (json['details'] as bool));
  }

  final bool details;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$detailsValue = this.details;
    _$result['details'] = _$detailsValue;
    return _$result;
  }

  GConditionalSpreadVars copyWith({bool? details}) {
    return GConditionalSpreadVars(details: details ?? this.details);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GConditionalSpreadVars(details: $details)';
  }
}

class GConditionalSpreadOnlyVars {
  const GConditionalSpreadOnlyVars({required this.details});

  factory GConditionalSpreadOnlyVars.fromJson(Map<String, dynamic> json) {
    return GConditionalSpreadOnlyVars(details: (json['details'] as bool));
  }

  final bool details;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$detailsValue = this.details;
    _$result['details'] = _$detailsValue;
    return _$result;
  }

  GConditionalSpreadOnlyVars copyWith({bool? details}) {
    return GConditionalSpreadOnlyVars(details: details ?? this.details);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalSpreadOnlyVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GConditionalSpreadOnlyVars(details: $details)';
  }
}

class GConditionalInlineFragmentVars {
  const GConditionalInlineFragmentVars({required this.details});

  factory GConditionalInlineFragmentVars.fromJson(Map<String, dynamic> json) {
    return GConditionalInlineFragmentVars(details: (json['details'] as bool));
  }

  final bool details;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$detailsValue = this.details;
    _$result['details'] = _$detailsValue;
    return _$result;
  }

  GConditionalInlineFragmentVars copyWith({bool? details}) {
    return GConditionalInlineFragmentVars(details: details ?? this.details);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalInlineFragmentVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GConditionalInlineFragmentVars(details: $details)';
  }
}

class GConditionalAndUnconditionalFieldVars {
  const GConditionalAndUnconditionalFieldVars({required this.details});

  factory GConditionalAndUnconditionalFieldVars.fromJson(
      Map<String, dynamic> json) {
    return GConditionalAndUnconditionalFieldVars(
        details: (json['details'] as bool));
  }

  final bool details;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$detailsValue = this.details;
    _$result['details'] = _$detailsValue;
    return _$result;
  }

  GConditionalAndUnconditionalFieldVars copyWith({bool? details}) {
    return GConditionalAndUnconditionalFieldVars(
        details: details ?? this.details);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GConditionalAndUnconditionalFieldVars &&
            _gqlUtils.deepEquals(toJson(), other.toJson()));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.deepHash(toJson()));
  }

  @override
  String toString() {
    return 'GConditionalAndUnconditionalFieldVars(details: $details)';
  }
}
