import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class ArticlesHero extends StatefulWidget {
  final String imagePath;
  final String title;

  const ArticlesHero({super.key, required this.imagePath, required this.title});

  @override
  State<ArticlesHero> createState() => _ArticlesHeroState();
}

class _ArticlesHeroState extends State<ArticlesHero> {
  bool isFavorite = false; // حالة المفضلة
  bool _imageLoaded = false;
  bool _imageFailed = false;

  @override
  Widget build(BuildContext context) {
    const double heroHeight =
        160; // use raw number and convert with .h where needed

    return Stack(
      children: [
        // ClipRRect عشان الكيرف يطبق على الصورة والـ placeholder
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: SizedBox(
            height: heroHeight.h,
            width: double.infinity,
            child: Image.network(
              widget.imagePath,
              height: heroHeight.h,
              width: double.infinity,
              fit: BoxFit.cover,
              // loadingBuilder: تكشف اذا الصورة خلصت تحميل
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  // الصورة اتحمّلت تمام — نحدّث الستايت مرة وحدة بعد الفريم
                  if (!_imageLoaded || _imageFailed) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (!mounted) return;
                      setState(() {
                        _imageLoaded = true;
                        _imageFailed = false;
                      });
                    });
                  }
                  return child;
                }
                // أثناء التحميل: placeholder بسيط
                return Container(
                  height: heroHeight.h,
                  width: double.infinity,
                  color: Colors.grey[200],
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.forSale),
                  ),
                );
              },
              // errorBuilder: لو حصل خطأ في تحميل الصورة
              errorBuilder: (context, error, stackTrace) {
                if (!_imageFailed || _imageLoaded) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!mounted) return;
                    setState(() {
                      _imageFailed = true;
                      _imageLoaded = false;
                    });
                  });
                }

                // placeholder مطابق للحجم والكيرف بداخل الـ ClipRRect
                return Container(
                  height: heroHeight.h,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 40.sp,
                      color: Colors.grey,
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Gradient نظهره فقط لما الصورة نجحت (لو عايز دائما خلي الشرط true)
        if (!_imageFailed)
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: Container(
              height: heroHeight.h,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.2),
                    Colors.black.withOpacity(0.6),
                  ],
                ),
              ),
            ),
          ),

        // العنوان موضوعة قليلًا فوق الأسفل (تبقى واضحة على التدرج)
        Positioned(
          left: 12.w,
          right: 12.w,
          bottom: 16.h,
          child: Text(
            widget.title,
            textAlign: TextAlign.left,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              shadows: [
                Shadow(color: Colors.black.withOpacity(0.7), blurRadius: 6),
              ],
            ),
          ),
        ),

        // زر المفضلة — ثابت يظهر فوق دائماً
        Positioned(
          top: 10,
          right: 12,
          child: GestureDetector(
            onTap: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
            child: Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isFavorite ? Icons.favorite_border : Icons.favorite_border,
                color: isFavorite ? Colors.red : Colors.white,
                size: 20.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
