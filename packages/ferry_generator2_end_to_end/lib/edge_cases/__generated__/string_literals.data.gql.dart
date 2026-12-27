// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

/// The query type for the schema.
class GStringLiteralsData {
  GStringLiteralsData({
    List<GStringLiteralsData_dollar?>? dollar,
    List<GStringLiteralsData_escapes?>? escapes,
    List<GStringLiteralsData_block?>? block,
    this.G__typename = 'Query',
  })  : dollar = dollar == null ? null : List.unmodifiable(dollar),
        escapes = escapes == null ? null : List.unmodifiable(escapes),
        block = block == null ? null : List.unmodifiable(block);

  factory GStringLiteralsData.fromJson(Map<String, dynamic> json) {
    return GStringLiteralsData(
      dollar: json['dollar'] == null
          ? null
          : List<GStringLiteralsData_dollar?>.unmodifiable(
              (json['dollar'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GStringLiteralsData_dollar.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      escapes: json['escapes'] == null
          ? null
          : List<GStringLiteralsData_escapes?>.unmodifiable(
              (json['escapes'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GStringLiteralsData_escapes.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      block: json['block'] == null
          ? null
          : List<GStringLiteralsData_block?>.unmodifiable(
              (json['block'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GStringLiteralsData_block.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  final List<GStringLiteralsData_dollar?>? dollar;

  final List<GStringLiteralsData_escapes?>? escapes;

  final List<GStringLiteralsData_block?>? block;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$dollarValue = this.dollar;
    _$result['dollar'] = _$dollarValue == null
        ? null
        : _$dollarValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    final _$escapesValue = this.escapes;
    _$result['escapes'] = _$escapesValue == null
        ? null
        : _$escapesValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    final _$blockValue = this.block;
    _$result['block'] = _$blockValue == null
        ? null
        : _$blockValue.map((_$e) => _$e == null ? null : _$e.toJson()).toList();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GStringLiteralsData copyWith({
    List<GStringLiteralsData_dollar?>? dollar,
    bool dollarIsSet = false,
    List<GStringLiteralsData_escapes?>? escapes,
    bool escapesIsSet = false,
    List<GStringLiteralsData_block?>? block,
    bool blockIsSet = false,
    String? G__typename,
  }) {
    return GStringLiteralsData(
      dollar: dollar != null || dollarIsSet ? dollar : this.dollar,
      escapes: escapes != null || escapesIsSet ? escapes : this.escapes,
      block: block != null || blockIsSet ? block : this.block,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GStringLiteralsData &&
            _gqlUtils.listEquals(dollar, other.dollar) &&
            _gqlUtils.listEquals(escapes, other.escapes) &&
            _gqlUtils.listEquals(block, other.block) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(dollar),
        _gqlUtils.listHash(escapes), _gqlUtils.listHash(block), G__typename);
  }

  @override
  String toString() {
    return 'GStringLiteralsData(dollar: $dollar, escapes: $escapes, block: $block, G__typename: $G__typename)';
  }
}

class GStringLiteralsData_dollar {
  const GStringLiteralsData_dollar({required this.G__typename});

  factory GStringLiteralsData_dollar.fromJson(Map<String, dynamic> json) {
    return GStringLiteralsData_dollar(
        G__typename: (json['__typename'] as String));
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GStringLiteralsData_dollar copyWith({String? G__typename}) {
    return GStringLiteralsData_dollar(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GStringLiteralsData_dollar &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GStringLiteralsData_dollar(G__typename: $G__typename)';
  }
}

class GStringLiteralsData_escapes {
  const GStringLiteralsData_escapes({required this.G__typename});

  factory GStringLiteralsData_escapes.fromJson(Map<String, dynamic> json) {
    return GStringLiteralsData_escapes(
        G__typename: (json['__typename'] as String));
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GStringLiteralsData_escapes copyWith({String? G__typename}) {
    return GStringLiteralsData_escapes(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GStringLiteralsData_escapes &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GStringLiteralsData_escapes(G__typename: $G__typename)';
  }
}

class GStringLiteralsData_block {
  const GStringLiteralsData_block({required this.G__typename});

  factory GStringLiteralsData_block.fromJson(Map<String, dynamic> json) {
    return GStringLiteralsData_block(
        G__typename: (json['__typename'] as String));
  }

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GStringLiteralsData_block copyWith({String? G__typename}) {
    return GStringLiteralsData_block(
        G__typename: G__typename ?? this.G__typename);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GStringLiteralsData_block &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename);
  }

  @override
  String toString() {
    return 'GStringLiteralsData_block(G__typename: $G__typename)';
  }
}
