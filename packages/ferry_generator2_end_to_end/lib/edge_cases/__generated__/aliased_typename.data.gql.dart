// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

/// The query type for the schema.
class GAliasedTypenameData {
  const GAliasedTypenameData({
    this.hero,
    this.human,
    this.G__typename = 'Query',
  });

  factory GAliasedTypenameData.fromJson(Map<String, dynamic> json) {
    return GAliasedTypenameData(
      hero: json['hero'] == null
          ? null
          : GAliasedTypenameData_hero.fromJson(
              (json['hero'] as Map<String, dynamic>)),
      human: json['human'] == null
          ? null
          : GAliasedTypenameData_human.fromJson(
              (json['human'] as Map<String, dynamic>)),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Hero for a given episode.
  final GAliasedTypenameData_hero? hero;

  final GAliasedTypenameData_human? human;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$heroValue = this.hero;
    _$result['hero'] = _$heroValue == null ? null : _$heroValue.toJson();
    final _$humanValue = this.human;
    _$result['human'] = _$humanValue == null ? null : _$humanValue.toJson();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GAliasedTypenameData copyWith({
    GAliasedTypenameData_hero? hero,
    bool heroIsSet = false,
    GAliasedTypenameData_human? human,
    bool humanIsSet = false,
    String? G__typename,
  }) {
    return GAliasedTypenameData(
      hero: hero != null || heroIsSet ? hero : this.hero,
      human: human != null || humanIsSet ? human : this.human,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GAliasedTypenameData &&
            hero == other.hero &&
            human == other.human &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, hero, human, G__typename);
  }

  @override
  String toString() {
    return 'GAliasedTypenameData(hero: $hero, human: $human, G__typename: $G__typename)';
  }
}

/// A character from the Star Wars universe.
sealed class GAliasedTypenameData_hero {
  const GAliasedTypenameData_hero({
    required this.type,
    required this.id,
    required this.G__typename,
  });

  factory GAliasedTypenameData_hero.fromJson(Map<String, dynamic> json) {
    switch (json['__typename'] as String) {
      case 'Human':
        return GAliasedTypenameData_hero__asHuman.fromJson(json);
      default:
        return GAliasedTypenameData_hero__unknown.fromJson(json);
    }
  }

  final String type;

  final String id;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['type'] = this.type;
    _$result['id'] = this.id;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }
}

extension GAliasedTypenameData_heroWhenExtension on GAliasedTypenameData_hero {
  _T when<_T>({
    required _T Function(GAliasedTypenameData_hero__asHuman) human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human(this as GAliasedTypenameData_hero__asHuman);
      default:
        return orElse();
    }
  }

  _T maybeWhen<_T>({
    _T Function(GAliasedTypenameData_hero__asHuman)? human,
    required _T Function() orElse,
  }) {
    switch (G__typename) {
      case 'Human':
        return human == null
            ? orElse()
            : human(this as GAliasedTypenameData_hero__asHuman);
      default:
        return orElse();
    }
  }
}

class GAliasedTypenameData_hero__asHuman extends GAliasedTypenameData_hero {
  GAliasedTypenameData_hero__asHuman({
    required String type,
    required String id,
    String G__typename = 'Human',
    this.homePlanet,
  }) : super(type: type, id: id, G__typename: G__typename);

  factory GAliasedTypenameData_hero__asHuman.fromJson(
      Map<String, dynamic> json) {
    return GAliasedTypenameData_hero__asHuman(
      type: (json['type'] as String),
      id: (json['id'] as String),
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

  GAliasedTypenameData_hero__asHuman copyWith({
    String? type,
    String? id,
    String? G__typename,
    String? homePlanet,
    bool homePlanetIsSet = false,
  }) {
    return GAliasedTypenameData_hero__asHuman(
      type: type ?? this.type,
      id: id ?? this.id,
      G__typename: G__typename ?? this.G__typename,
      homePlanet:
          homePlanet != null || homePlanetIsSet ? homePlanet : this.homePlanet,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GAliasedTypenameData_hero__asHuman &&
            type == other.type &&
            id == other.id &&
            G__typename == other.G__typename &&
            homePlanet == other.homePlanet);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, type, id, G__typename, homePlanet);
  }

  @override
  String toString() {
    return 'GAliasedTypenameData_hero__asHuman(type: $type, id: $id, G__typename: $G__typename, homePlanet: $homePlanet)';
  }
}

/// A character from the Star Wars universe.
class GAliasedTypenameData_hero__unknown extends GAliasedTypenameData_hero {
  GAliasedTypenameData_hero__unknown({
    required String type,
    required String id,
    required String G__typename,
  }) : super(type: type, id: id, G__typename: G__typename);

  factory GAliasedTypenameData_hero__unknown.fromJson(
      Map<String, dynamic> json) {
    return GAliasedTypenameData_hero__unknown(
      type: (json['type'] as String),
      id: (json['id'] as String),
      G__typename: (json['__typename'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    final _$result = super.toJson();
    return _$result;
  }

  GAliasedTypenameData_hero__unknown copyWith({
    String? type,
    String? id,
    String? G__typename,
  }) {
    return GAliasedTypenameData_hero__unknown(
      type: type ?? this.type,
      id: id ?? this.id,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GAliasedTypenameData_hero__unknown &&
            type == other.type &&
            id == other.id &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, type, id, G__typename);
  }

  @override
  String toString() {
    return 'GAliasedTypenameData_hero__unknown(type: $type, id: $id, G__typename: $G__typename)';
  }
}

class GAliasedTypenameData_human {
  const GAliasedTypenameData_human({
    this.G__typename = 'Human',
    required this.id,
  });

  factory GAliasedTypenameData_human.fromJson(Map<String, dynamic> json) {
    return GAliasedTypenameData_human(
      G__typename: (json['__typename'] as String),
      id: (json['id'] as String),
    );
  }

  final String G__typename;

  final String id;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['__typename'] = this.G__typename;
    _$result['id'] = this.id;
    return _$result;
  }

  GAliasedTypenameData_human copyWith({
    String? G__typename,
    String? id,
  }) {
    return GAliasedTypenameData_human(
      G__typename: G__typename ?? this.G__typename,
      id: id ?? this.id,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GAliasedTypenameData_human &&
            G__typename == other.G__typename &&
            id == other.id);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, G__typename, id);
  }

  @override
  String toString() {
    return 'GAliasedTypenameData_human(G__typename: $G__typename, id: $id)';
  }
}
