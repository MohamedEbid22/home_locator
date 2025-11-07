import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/data/model/property_model.dart'; // ← استورد الموديل الصح
import 'package:home_locator/view/widget/PropertyTile.dart';

class PropertyVerticalList extends StatelessWidget {
  final List<PropertyModel> properties;
  final void Function(PropertyModel) onDetails;

  const PropertyVerticalList({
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

    return ListView.separated(
      itemCount: properties.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      separatorBuilder: (_, __) => SizedBox(height: 10.h), // مسافة بين العناصر
      itemBuilder: (context, index) {
        final p = properties[index];
        return PropertyTile(property: p, onDetails: () => onDetails(p));
      },
    );
  }
}
