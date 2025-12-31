import 'package:flutter/material.dart';

import '../../domain/entities/filters.dart';

class FiltersModel {
  final String query;
  final String? size;
  final String gender;
  final bool withDiscount;
  final RangeValues? priceRange;

  FiltersModel({
    required this.query,
    required this.size,
    required this.gender,
    required this.withDiscount,
    required this.priceRange,
  });

  factory FiltersModel.fromEntity(Filters filters) {
    return FiltersModel(
      query: filters.query,
      size: filters.size,
      gender: filters.gender,
      withDiscount: filters.withDiscount,
      priceRange: filters.priceRange,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "query": query,
      "size": size ?? '',
      "gender": gender,
      "withDiscount": withDiscount,
      "priceMin": priceRange?.start.toInt() ?? 0,
      "priceMax": priceRange?.end.toInt() ?? 0,
    };
  }
}
