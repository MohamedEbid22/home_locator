import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/view/widget/Badge.dart';

class PropertyImageHeader extends StatelessWidget {
  final String imagePath;
  final String badgeText;
  final String? city; // نص بسيط (للتوافق للخلف)

  const PropertyImageHeader({
    super.key,
    required this.imagePath,
    required this.badgeText,
    this.city,
  });

  @override
  Widget build(BuildContext context) {
    final Widget img =
        imagePath.isEmpty
            ? const ColoredBox(color: Color(0xFFEFEFEF))
            : Image.network(
              imagePath, // ✅ صح: ويدجت
              height: 140.h,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder:
                  (_, __, ___) => const ColoredBox(
                    color: Color(0xFFEFEFEF),
                    child: Center(child: Icon(Icons.image_not_supported)),
                  ),
            );

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
          child: img,
        ),

        // بادج الحالة
        Positioned(top: 8, left: 8, child: Badge_(text: badgeText)),

        // أكشنز يمين فوق
        Positioned(
          top: 8,
          right: 8,
          child: Row(
            children: const [
              Icon(Icons.favorite_border, color: Colors.white, size: 20),
              SizedBox(width: 6),
              Icon(Icons.share, color: Colors.white, size: 20),
            ],
          ),
        ),

        // شريط خفيف للتباين (اختياري لكنه مفيد لقراءة النص)
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: const [Color(0x66000000), Color(0x00000000)],
                ),
              ),
            ),
          ),
        ),

        // المدينة أسفل يسار — مع قيود عرض لمنع الـ overflow
        Positioned(
          bottom: 8,
          left: 8,
          right: 120, // ✅ مهم جدًا علشان يقيّد العرض
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.black45,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.location_on, size: 14.sp, color: Colors.white),
                SizedBox(width: 6.w),
                // ✅ نخلي النص يتمدّد جوّا المساحة المتاحة فقط
                Expanded(
                  child: DefaultTextStyle(
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    child: Text(
                      (city ?? 'Unknown').split(',').first.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
