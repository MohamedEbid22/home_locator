import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/Properties/PropertyCard.dart';

class PropertyList extends StatelessWidget {
  final List<PropertyModel> items;
  final void Function(PropertyModel) onTap;
  final ScrollController? controller;
  final bool appendLoader;

  const PropertyList({
    required this.items,
    required this.onTap,
    this.controller,
    this.appendLoader = false,
  });

  @override
  Widget build(BuildContext context) {
    final count = items.length + (appendLoader ? 1 : 0);
    return ListView.separated(
      controller: controller,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: count,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, i) {
        if (appendLoader && i == count - 1) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.forSale),
            ),
          );
        }
        final p = items[i];
        return PropertyCard(
          // عدّل كارتك ليستقبل PropertyModel
          property: p,
          onTap: () => onTap(p),
        );
      },
    );
  }
}
