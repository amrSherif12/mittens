import 'package:flutter/material.dart';

class Filters {
  final String query;
  final String? size;
  final String gender;
  final bool withDiscount;
  final RangeValues priceRange;

  Filters({
    this.query = '',
    this.size,
    this.gender = "Male",
    this.withDiscount = false,
    this.priceRange = const RangeValues(0, 3000),
  });

  Filters copyWith({
    String? query,
    String? size,
    String? gender,
    bool? withDiscount,
    RangeValues? priceRange,
  }) {
    return Filters(
      query: query ?? this.query,
      size: size ?? this.size,
      gender: gender ?? this.gender,
      withDiscount: withDiscount ?? this.withDiscount,
      priceRange: priceRange ?? this.priceRange,
    );
  }
}
