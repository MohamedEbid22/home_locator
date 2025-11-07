import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/view/widget/Badge.dart';

class ThumbWithBadge extends StatelessWidget {
  final String imagePath;
  final bool isNew;

  const ThumbWithBadge({
    super.key,
    required this.imagePath,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    final bool isNetwork = imagePath.startsWith('http');

    final Widget image =
        isNetwork
            ? Image.network(
              imagePath,
              height: 188.h,
              width: 130.w,
              fit: BoxFit.cover,
              errorBuilder:
                  (_, __, ___) => Container(
                    height: 185.h,
                    width: 130.w,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  ),
            )
            : Image.asset(
              imagePath,
              height: 185.h,
              width: 130.w,
              fit: BoxFit.cover,
            );

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(16.r)),
          child: image,
        ),
        if (isNew) Positioned(top: 8, left: 8, child: Badge_(text: "New")),
      ],
    );
  }
}
