import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CityChips extends StatelessWidget {
  final List<String> items;
  final void Function(String) onTap;

  const CityChips({super.key, required this.items, required this.onTap});

  bool _isArabic(String text) {
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    return arabicRegex.hasMatch(text);
  }

  @override
  Widget build(BuildContext context) {
    final sortedItems = [
      ...items.where((e) => !_isArabic(e)),
      ...items.where((e) => _isArabic(e)),
    ];

    return SizedBox(
      height: 60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: sortedItems.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final label = sortedItems[index];
          return GestureDetector(
            onTap: () => onTap(label),
            child: Chip(
              label: Text(label, style: TextStyle(fontSize: 14.sp)),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        },
      ),
    );
  }
}
