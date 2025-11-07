import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/widget/Properties/Badge_por.dart';

class HeroImage extends StatelessWidget {
  final String imagePath; // URL أو asset path
  final String city; // نص العنوان/المدينة
  final String status; // "For Sale" / "For Rent" / إلخ
  final bool isNew; // علم للجديد

  const HeroImage({
    required this.imagePath,
    required this.city,
    required this.status,
    required this.isNew,
  });

  String get _statusText {
    final s = status.toLowerCase();
    if (s.contains('rent')) return 'For Rent';
    if (s.contains('sale')) return 'For Sale';
    return status.isNotEmpty ? status : 'Available';
  }

  @override
  Widget build(BuildContext context) {
    final isNetwork = imagePath.startsWith('http');
    final imageWidget =
        isNetwork
            ? Image.network(
              imagePath,
              height: 160.h,
              width: double.infinity,
              fit: BoxFit.cover,
            )
            : Image.asset(
              imagePath,
              height: 160.h,
              width: double.infinity,
              fit: BoxFit.cover,
            );

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: imageWidget,
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Badge_por(text: _statusText, color: AppColors.primaryColor),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Row(
            children: const [
              Icon(Icons.favorite_border, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Icon(Icons.share, color: Colors.white, size: 20),
            ],
          ),
        ),
        Positioned(
          bottom: 12,
          left: 12,
          child: Row(
            children: [
              Icon(Icons.location_on, color: Colors.white, size: 14.sp),
              SizedBox(width: 4.w),
              Text(
                city,
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
            ],
          ),
        ),
        if (isNew)
          Positioned(
            bottom: 12,
            right: 12,
            child: Badge_por(text: "New", color: AppColors.forSale),
          ),
      ],
    );
  }
}
