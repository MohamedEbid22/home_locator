import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/data/model/Area_model.dart';
import 'package:home_locator/view/widget/Areas/AreaCard.dart';

class AreaList extends StatelessWidget {
  final List<Area> areas;
  final void Function(Area) onTap;

  const AreaList({super.key, required this.areas, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.r),
      itemCount: areas.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder:
          (context, index) =>
              AreaCard(area: areas[index], onTap: () => onTap(areas[index])),
    );
  }
}
