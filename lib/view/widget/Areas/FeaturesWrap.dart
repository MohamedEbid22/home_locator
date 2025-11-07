import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/view/widget/Areas/FeaturePill.dart';

class FeaturesWrap extends StatelessWidget {
  final List<String> features;
  final int maxItems;
  const FeaturesWrap({super.key, required this.features, this.maxItems = 6});

  @override
  Widget build(BuildContext context) {
    final items = features.take(maxItems).toList();
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: items.map((f) => FeaturePill(text: f)).toList(),
    );
  }
}
