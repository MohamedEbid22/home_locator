import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/PropertyCard.dart';

class PropertyHorizontalList extends StatelessWidget {
  final List<PropertyModel> properties;
  final void Function(PropertyModel) onDetails;

  const PropertyHorizontalList({
    super.key,
    required this.properties,
    required this.onDetails,
  });

  @override
  Widget build(BuildContext context) {
    if (properties.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: const Text("No properties available right now."),
      );
    }

    return SizedBox(
      height: 320.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: properties.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w), // مسافة بين الكروت
        itemBuilder: (context, index) {
          final p = properties[index];
          return SizedBox(
            width: 280.w,
            child: PropertyCard(property: p, onDetails: () => onDetails(p)),
          );
        },
      ),
    );
  }
}
