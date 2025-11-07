import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/Article_model.dart'; // ✅ استيراد Article
import 'package:home_locator/view/widget/Articles/Articles_Hero.dart';

class ArticlesCard extends StatelessWidget {
  final Article article;
  final VoidCallback onTap;

  const ArticlesCard({super.key, required this.article, required this.onTap});

  bool isArabic(String text) {
    final arabicRegExp = RegExp(r'^[\u0600-\u06FF]');
    return arabicRegExp.hasMatch(text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(20.r),
        shadowColor: Colors.black.withOpacity(0.15),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ArticlesHero(
                imagePath: article.coverImage, // ✅ Article.coverImage
                title: article.title, // ✅ Article.title
              ),
              Padding(
                padding: EdgeInsets.all(12.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height:
                          12.sp *
                          1.5 *
                          3, // 👈 12.sp (حجم الخط) * 1.5 (line height) * 3 أسطر
                      child: Text(
                        article.description,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.secondaryText,
                          height: 1.5, // 👈 المسافة بين الأسطر
                        ),
                        textDirection:
                            isArabic(article.description)
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                        textAlign:
                            isArabic(article.description)
                                ? TextAlign.right
                                : TextAlign.left,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    SizedBox(height: 5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.favorite_border,
                              size: 16.sp,
                              color: AppColors.secondaryText,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "${article.likes} Likes", // ✅ Article.likes
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: onTap,
                          child: Text(
                            "Read More",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.forSale,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
