import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/widget/Areas/GrowthBadge.dart';

class AreaHero extends StatelessWidget {
  final String imagePath;
  final double growthPercentage;

  const AreaHero({
    super.key,
    required this.imagePath,
    required this.growthPercentage,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: Image.network(
            imagePath,
            height: 160.h,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 160.h,
                color: Colors.grey[200],
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.forSale),
                ),
              );
            },
            errorBuilder:
                (context, error, stackTrace) => Container(
                  height: 160.h,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.broken_image,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
          ),
        ),

        Positioned(
          top: 10,
          right: 12,
          child: GrowthBadge(value: growthPercentage),
        ),
      ],
    );
  }
}
