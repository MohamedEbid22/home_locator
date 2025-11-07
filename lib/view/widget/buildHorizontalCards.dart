import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:home_locator/core/constant/color.dart';

Widget _buildHorizontalCards() {
  return SizedBox(
    height: 308.h,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Container(
          width: 280.w,
          margin: EdgeInsets.only(right: 12.w),
          decoration: BoxDecoration(
            color: AppColors.lightBackground,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Image & Top Overlay ---
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.r),
                    ),
                    child: Image.asset(
                      "assets/images/h${index + 1}.webp",
                      height: 140.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 5, 77, 125),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "For Sale",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Row(
                      children: [
                        Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 20,
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.share, color: Colors.white, size: 20),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14.sp,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          "New Cairo",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // --- Info Section ---
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Modern Villa",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14.sp,
                        color: AppColors.primaryText,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "New Cairo",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    SizedBox(height: 8.h),

                    // --- Property Details Row ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _iconText(Icons.bed, "4", "Beds: "),
                        _iconText(Icons.bathtub, "3", "Baths: "),
                        _iconText(Icons.square_foot, "250m²", "Sqft: "),
                      ],
                    ),

                    Divider(height: 16.h, color: Colors.grey[300]),

                    // --- Price and Contact Row ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "500,000" + " EGP",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.phone,
                                color: AppColors.primaryColor,
                                size: 20,
                              ),
                              onPressed: () {
                                print("object");
                              },
                            ),
                            IconButton(
                              icon: FaIcon(
                                FontAwesomeIcons.whatsapp,
                                size: 18,
                                color: AppColors.forSale,
                              ),
                              onPressed: () {
                                Get.offAllNamed("/PropertyDetailsPage");
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // --- View Details Button ---
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.forSale,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16.r),
                  ),
                ),
                child: TextButton(
                  onPressed: () {
                    print("Pressed WhatsApp Button");
                    Get.toNamed("/PropertyDetailsPage");
                  },
                  child: Text(
                    "View Details",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

// Helper Widget for icon + text
Widget _iconText(IconData icon, String label, String text) {
  return Row(
    children: [
      Icon(icon, size: 14.sp, color: AppColors.secondaryText),
      SizedBox(width: 4),
      Text(
        text,
        style: TextStyle(fontSize: 12.sp, color: AppColors.secondaryText),
      ),
      Text(
        label,
        style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
      ),
    ],
  );
}
