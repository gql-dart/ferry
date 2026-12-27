// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:ferry_generator2_end_to_end/graphql/__generated__/schema.utils.gql.dart'
    as _gqlUtils;

/// The query type for the schema.
class GReviewsForDefaultEpisodeData {
  GReviewsForDefaultEpisodeData({
    List<GReviewsForDefaultEpisodeData_reviews?>? reviews,
    this.G__typename = 'Query',
  }) : reviews = reviews == null ? null : List.unmodifiable(reviews);

  factory GReviewsForDefaultEpisodeData.fromJson(Map<String, dynamic> json) {
    return GReviewsForDefaultEpisodeData(
      reviews: json['reviews'] == null
          ? null
          : List<GReviewsForDefaultEpisodeData_reviews?>.unmodifiable(
              (json['reviews'] as List<dynamic>)
                  .map((_$e) => _$e == null
                      ? null
                      : GReviewsForDefaultEpisodeData_reviews.fromJson(
                          (_$e as Map<String, dynamic>)))
                  .toList()),
      G__typename: (json['__typename'] as String),
    );
  }

  /// Reviews for a given episode.
  final List<GReviewsForDefaultEpisodeData_reviews?>? reviews;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    final _$reviewsValue = this.reviews;
    _$result['reviews'] = _$reviewsValue == null
        ? null
        : _$reviewsValue
            .map((_$e) => _$e == null ? null : _$e.toJson())
            .toList();
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GReviewsForDefaultEpisodeData copyWith({
    List<GReviewsForDefaultEpisodeData_reviews?>? reviews,
    bool reviewsIsSet = false,
    String? G__typename,
  }) {
    return GReviewsForDefaultEpisodeData(
      reviews: reviews != null || reviewsIsSet ? reviews : this.reviews,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GReviewsForDefaultEpisodeData &&
            _gqlUtils.listEquals(reviews, other.reviews) &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, _gqlUtils.listHash(reviews), G__typename);
  }

  @override
  String toString() {
    return 'GReviewsForDefaultEpisodeData(reviews: $reviews, G__typename: $G__typename)';
  }
}

class GReviewsForDefaultEpisodeData_reviews {
  const GReviewsForDefaultEpisodeData_reviews({
    required this.stars,
    this.G__typename = 'Review',
  });

  factory GReviewsForDefaultEpisodeData_reviews.fromJson(
      Map<String, dynamic> json) {
    return GReviewsForDefaultEpisodeData_reviews(
      stars: (json['stars'] as int),
      G__typename: (json['__typename'] as String),
    );
  }

  final int stars;

  final String G__typename;

  Map<String, dynamic> toJson() {
    final _$result = <String, dynamic>{};
    _$result['stars'] = this.stars;
    _$result['__typename'] = this.G__typename;
    return _$result;
  }

  GReviewsForDefaultEpisodeData_reviews copyWith({
    int? stars,
    String? G__typename,
  }) {
    return GReviewsForDefaultEpisodeData_reviews(
      stars: stars ?? this.stars,
      G__typename: G__typename ?? this.G__typename,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is GReviewsForDefaultEpisodeData_reviews &&
            stars == other.stars &&
            G__typename == other.G__typename);
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, stars, G__typename);
  }

  @override
  String toString() {
    return 'GReviewsForDefaultEpisodeData_reviews(stars: $stars, G__typename: $G__typename)';
  }
}
