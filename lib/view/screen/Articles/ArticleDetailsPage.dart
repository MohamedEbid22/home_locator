import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/data/model/Article_model.dart';
import 'package:home_locator/core/constant/color.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article article;

  const ArticleDetailsPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final imageUrl = article.coverImage;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8.r),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black45,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        actions: [
          _iconCircle(Icons.favorite_border),
          SizedBox(width: 8.w),
          _iconCircle(Icons.share),
          SizedBox(width: 8.w),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة الكوفر مع fallback
            ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16.r),
                bottomRight: Radius.circular(16.r),
              ),
              child:
                  (article.coverImage != null &&
                          article.coverImage!.startsWith("http"))
                      ? Image.network(
                        article.coverImage!,
                        height: 300.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // لو الصورة من النت فشلت، عرض أيقونة بدل الصورة
                          return Container(
                            height: 300.h,
                            width: double.infinity,
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.image_not_supported, // أيقونة افتراضية
                              size: 80,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                      : Container(
                        height: 300.h,
                        width: double.infinity,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image, // أيقونة افتراضية لو مفيش رابط
                          size: 80,
                          color: Colors.grey,
                        ),
                      ),
            ),

            Padding(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان
                  Text(
                    article.title ?? "No Title",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 8.h),

                  // الناشر (placeholder حالياً)
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 16.r,
                        backgroundImage: const AssetImage(
                          "assets/images/logo_1024.png",
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "Homelocator",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),
                  Divider(),
                  SizedBox(height: 10.h),

                  // محتوى المقال (Markdown)
                  MarkdownBody(
                    data: article.content ?? "No content",
                    selectable: true,
                    styleSheet: MarkdownStyleSheet(
                      h1: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      h2: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      p: TextStyle(
                        fontSize: 16.sp,
                        color: AppColors.primaryText,
                      ),
                      blockquoteDecoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: AppColors.primaryColor,
                            width: 4,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 10.h),
                  Divider(),
                  SizedBox(height: 10.h),
                  Text(
                    "Tags",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18.sp,
                    ),
                  ),
                  SizedBox(height: 10.h),

                  // التاجز
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children:
                        article.tags?.map((tag) {
                          return Chip(
                            label: Text(
                              tag,
                              style: TextStyle(
                                color: AppColors.forSale,
                                fontWeight: FontWeight.w600,
                                fontSize: 13.sp,
                              ),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 6.h,
                            ),
                            backgroundColor: AppColors.forSale.withOpacity(
                              0.08,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.r),
                              side: BorderSide(
                                color: AppColors.forSale.withOpacity(0.3),
                              ),
                            ),
                            elevation: 2,
                            shadowColor: Colors.black12,
                          );
                        }).toList() ??
                        [],
                  ),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconCircle(IconData icon) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black45,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: () {},
      ),
    );
  }
}
