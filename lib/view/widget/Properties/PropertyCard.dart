import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/BottomCTA.dart';
import 'package:home_locator/view/widget/ContactButtons.dart';
import 'package:home_locator/view/widget/Home/TitleWithFav.dart';
import 'package:home_locator/view/widget/Properties/HeroImage.dart';
import 'package:home_locator/view/widget/Properties/PriceAndActions.dart';
import 'package:home_locator/view/widget/PropertySpecsRow.dart';

class PropertyCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onTap;

  const PropertyCard({required this.property, required this.onTap, super.key});

  // دالة تنسيق السعر: 1200000 -> 1,200,000
  String _fmt(num? n) {
    if (n == null) return '0';
    final s = n.toStringAsFixed(0);
    final buf = StringBuffer();
    int count = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      buf.write(s[i]);
      count++;
      if (count == 3 && i != 0) {
        buf.write(',');
        count = 0;
      }
    }
    return buf.toString().split('').reversed.join();
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        property.coverImage?.url ??
        (property.images.isNotEmpty ? property.images.first.url : '');

    final priceText = _fmt(property.price); // ← استخدمنا الدالة هنا

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeroImage(
            imagePath: imageUrl,
            city: property.location.formattedAddress ?? '',
            status: property.status ?? '',
            isNew: property.featured ?? false,
          ),
          Padding(
            padding: EdgeInsets.all(12.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleWithFav(title: property.title),
                SizedBox(height: 4.h),
                Text(
                  property.location.formattedAddress ?? '',
                  style: TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                PropertySpecsRow(
                  beds: (property.bedrooms ?? 0).toString(),
                  baths: (property.bathrooms ?? 0).toString(),
                  area: (property.squareMeter ?? 0).toString(),
                ),
                Divider(height: 24.h, color: Colors.grey.shade300),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PriceAndActions(
                      price: priceText, // ← سترينج مُنسّق
                      currency: 'EGP', // PropertyModel ما فيهوش currency
                    ),
                    ContactButtons(
                      whatsappmassage:
                          "Hi, I'm interested in ${property.title}" +
                          property.coverImage!.url,
                    ),
                  ],
                ),
              ],
            ),
          ),
          BottomCTA(text: "View Details", onPressed: onTap),
        ],
      ),
    );
  }
}
