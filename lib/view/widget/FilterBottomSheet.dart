import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/data/model/place_entity.dart';
import 'package:home_locator/view/widget/CityPickerBottomSheet.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({Key? key}) : super(key: key);

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  RangeValues priceRange = const RangeValues(1000000, 300000000);
  RangeValues areaRange = const RangeValues(
    5,
    1500,
  ); // ✅ رفع الحد الأقصى إلى 1500 م²

  String selectedBedrooms = "Any";
  String selectedbathsrooms = "Any";
  String selectedStatus = "Any";

  String? selectedCityName; // عرض للمستخدم
  String? selectedPlaceId; // يستخدم في الكويري
  String selectedSortBy = "All";
  final List<String> sortOptions = [
    "All",
    "recommended",
    "newest",
    "price_asc",
    "price_desc",
  ];
  final List<String> bedroomOptions = ["Any", "1", "2", "3", "4"];
  final List<String> bathrooms = ["Any", "1", "2", "3", "4"];
  final List<String> statusOptions = ["Any", "For Sale", "For Rent"];

  void _resetFilters() {
    setState(() {
      priceRange = const RangeValues(100000, 10000000);
      areaRange = const RangeValues(5, 1500); // ✅ تحديث reset
      selectedBedrooms = "Any";
      selectedbathsrooms = "Any";
      selectedStatus = "Any";
      selectedCityName = null;
      selectedPlaceId = null;
      selectedSortBy = "All";
    });
  }

  int? _parseBedrooms(String v) {
    if (v == 'Any') return null;
    if (v.endsWith('+')) return int.tryParse(v.replaceAll('+', '')) ?? 5;
    return int.tryParse(v);
  }

  Future<void> _pickCity() async {
    final res = await showModalBottomSheet<PlaceEntity>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder:
          (_) => const SizedBox(height: 560, child: CityPickerBottomSheet()),
    );

    if (res != null) {
      setState(() {
        selectedCityName = res.name;
        selectedPlaceId = res.placeId;
      });
    }
  }

  int? _parseBathrooms(String v) {
    if (v == 'Any') return null;
    return int.tryParse(v);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Filter Properties",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryText,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: AppColors.iconColor),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            SizedBox(height: 10.h),

            // Price
            _buildSectionWithSlider(
              icon: Icons.attach_money,
              label: "Price Range (EGP)",
              rangeValues: priceRange,
              min: 0,
              max: 300000000,
              divisions: 200,
              onChanged: (values) => setState(() => priceRange = values),
            ),
            SizedBox(height: 20.h),

            // Area
            _buildSectionWithSlider(
              icon: Icons.square_foot,
              label: "Area Range (m²)",
              rangeValues: areaRange,
              min: 0,
              max: 1500, // ✅ تعديل الحد الأقصى
              divisions: 200, // ✅ زيادة التقسيمات
              onChanged: (values) => setState(() => areaRange = values),
            ),
            SizedBox(height: 20.h),

            // Bedrooms
            _buildChoiceChips(
              icon: Icons.bed,
              label: "Bedrooms",
              options: bedroomOptions,
              selectedValue: selectedBedrooms,
              onSelected: (value) => setState(() => selectedBedrooms = value),
            ),
            SizedBox(height: 20.h),

            // Bathrooms
            _buildChoiceChips(
              icon: Icons.bathtub_rounded,
              label: "Bathrooms",
              options: bathrooms,
              selectedValue: selectedbathsrooms,
              onSelected: (value) => setState(() => selectedbathsrooms = value),
            ),
            SizedBox(height: 20.h),

            // City / place_id
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Icon(
                    Icons.location_city,
                    size: 20.sp,
                    color: AppColors.iconColor,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    "City",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            ListTile(
              tileColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              title: Text(
                selectedCityName ?? "Select city/area",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondaryText,
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: _pickCity,
            ),
            SizedBox(height: 20.h),

            // Status
            _buildChoiceChips(
              icon: Icons.sell,
              label: "Status",
              options: statusOptions,
              selectedValue: selectedStatus,
              onSelected: (value) => setState(() => selectedStatus = value),
            ),
            SizedBox(height: 30.h),

            // Sort By
            _buildChoiceChips(
              icon: Icons.sort,
              label: "Sort By",
              options: sortOptions,
              selectedValue: selectedSortBy,
              onSelected: (value) => setState(() => selectedSortBy = value),
            ),
            SizedBox(height: 30.h),

            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _resetFilters,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.primaryColor),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      "Reset",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final result = FilterResult(
                        priceFrom: priceRange.start,
                        priceTo: priceRange.end,
                        areaFrom: areaRange.start,
                        areaTo: areaRange.end,
                        bedrooms: _parseBedrooms(selectedBedrooms),
                        city: selectedCityName,
                        bathrooms: _parseBathrooms(selectedbathsrooms),
                        status: selectedStatus == 'Any' ? null : selectedStatus,
                        placeId: selectedPlaceId,
                        sortBy: selectedSortBy == "All" ? null : selectedSortBy,
                      );
                      Navigator.pop(context, result);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.forSale,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: const Text(
                      "Apply Filter",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helpers
  Widget _buildSectionWithSlider({
    required IconData icon,
    required String label,
    required RangeValues rangeValues,
    required double min,
    required double max,
    required int divisions,
    required Function(RangeValues) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20.sp, color: AppColors.iconColor),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "${rangeValues.start.toInt()}", // ✅ عرض بالمتر المربع
              style: TextStyle(color: AppColors.primaryText),
            ),
            Text(
              "${rangeValues.end.toInt()}", // ✅ عرض بالمتر المربع
              style: TextStyle(color: AppColors.primaryText),
            ),
          ],
        ),
        RangeSlider(
          values: rangeValues,
          min: min,
          max: max,
          divisions: divisions,
          activeColor: AppColors.primaryColor,
          inactiveColor: AppColors.primaryColor.withOpacity(0.3),
          labels: RangeLabels(
            "${rangeValues.start.toInt()}",
            "${rangeValues.end.toInt()}",
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildChoiceChips({
    required IconData icon,
    required String label,
    required List<String> options,
    required String selectedValue,
    required Function(String) onSelected,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20.sp, color: AppColors.iconColor),
            SizedBox(width: 6.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Wrap(
          spacing: 8.w,
          children:
              options.map((option) {
                final isSelected = option == selectedValue;
                return ChoiceChip(
                  label: Text(option),
                  selected: isSelected,
                  onSelected: (_) => onSelected(option),
                  selectedColor: AppColors.forSale,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : AppColors.primaryText,
                  ),
                  backgroundColor: Colors.grey[200],
                );
              }).toList(),
        ),
      ],
    );
  }
}
