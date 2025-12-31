import 'package:flutter/material.dart';
import 'package:mittens/core/string_constants.dart';

import '../../domain/entities/filters.dart';

class FiltersWidget extends StatefulWidget {
  final Filters filters;
  final ValueChanged<Filters> onApply;

  const FiltersWidget({
    super.key,
    required this.filters,
    required this.onApply,
  });

  @override
  State<FiltersWidget> createState() => _FiltersWidgetState();
}

class _FiltersWidgetState extends State<FiltersWidget> {
  late Filters newFilters;

  @override
  void initState() {
    newFilters = Filters(
      size: widget.filters.size,
      gender: widget.filters.gender,
      withDiscount: widget.filters.withDiscount,
      priceRange: widget.filters.priceRange,
      query: widget.filters.query,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(
        shrinkWrap: true,
        children: [
          Text('Filters', style: TextStyle(fontSize: 22)),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text('Price', style: TextStyle(fontSize: 19)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 230,
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 1,
                        activeTrackColor: Colors.grey.shade800,
                        inactiveTrackColor: Colors.grey.shade400,
                        rangeThumbShape: const RoundRangeSliderThumbShape(
                          enabledThumbRadius: 5,
                        ),
                        rangeTickMarkShape: const RoundRangeSliderTickMarkShape(
                          tickMarkRadius: 0,
                        ),
                        thumbColor: Colors.grey.shade900,
                      ),
                      child: RangeSlider(
                        min: 0,
                        max: 3000,
                        values: newFilters.priceRange,
                        onChanged: (range) {
                          newFilters = newFilters.copyWith(priceRange: range);
                          setState(() {});
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.only(left: 18),
                    child: Text(
                      '${newFilters.priceRange.start.toInt()} EGP - ${newFilters.priceRange.end.toInt()} EGP',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text('Size', style: TextStyle(fontSize: 19)),
              ),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 7,
                  runSpacing: 10,
                  children: StringConstants.sizes.map((size) {
                    final isSelected = newFilters.size == size;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          newFilters = newFilters.copyWith(size: size);
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.grey.shade900
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: isSelected
                                ? Colors.grey.shade900
                                : Colors.grey.shade500,
                          ),
                        ),
                        child: Text(
                          size,
                          style: TextStyle(
                            fontSize: 12,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              const Text('Gender', style: TextStyle(fontSize: 19)),
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 7,
                  children: ['Male', 'Female', 'Unisex'].map((gender) {
                    final isSelected = newFilters.gender == gender;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          newFilters = newFilters.copyWith(gender: gender);
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.grey.shade900
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: isSelected
                                ? Colors.grey.shade900
                                : Colors.grey.shade500,
                          ),
                        ),
                        child: Text(
                          gender,
                          style: TextStyle(
                            fontSize: 12,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text('Discount', style: TextStyle(fontSize: 19)),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  setState(() {
                    newFilters = newFilters.copyWith(
                      withDiscount: !newFilters.withDiscount,
                    );
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: newFilters.withDiscount
                        ? Colors.red.shade600
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      color: newFilters.withDiscount
                          ? Colors.red.shade600
                          : Colors.grey.shade500,
                    ),
                  ),
                  child: Text(
                    'On Sale',
                    style: TextStyle(
                      fontSize: 12,
                      color: newFilters.withDiscount
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade900,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 2,
                ),
                onPressed: () {
                  widget.onApply(newFilters);
                },
                child: const Text(
                  'Save Filters',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
