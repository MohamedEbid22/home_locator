import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/BottomCTA.dart';
import 'package:home_locator/view/widget/Home/CityRow.dart';
import 'package:home_locator/view/widget/Home/TitleWithFav.dart';
import 'package:home_locator/view/widget/PropertySpecsRow.dart';
import 'package:home_locator/view/widget/ThumbWithBadge.dart';
import 'package:intl/intl.dart';

class PropertyTile extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onDetails;

  const PropertyTile({
    super.key,
    required this.property,
    required this.onDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ThumbWithBadge(
                imagePath: property.coverImage!.url,
                isNew: property.featured ?? true,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(10.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TitleWithFav(title: property.title),
                      CityRow(
                        city: property.location.formattedAddress.toString(),
                      ),
                      SizedBox(height: 4.h),
                      Divider(color: Colors.grey[300], thickness: 1),
                      SizedBox(height: 4.h),
                      PropertySpecsRow.vertical(
                        beds: property.bedrooms.toString(),
                        baths: property.bathrooms.toString(),
                        area: property.squareMeter.toString(),
                      ),
                      SizedBox(height: 4.h),
                      Divider(color: Colors.grey[300], thickness: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            property.price != null
                                ? NumberFormat(
                                  '#,###',
                                  'en',
                                ).format(property.price)
                                : "N/A",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          IconButton(
                            icon: FaIcon(
                              FontAwesomeIcons.whatsapp,
                              size: 20.sp,
                              color: AppColors.forSale,
                            ),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          BottomCTA(text: "View Details", onPressed: onDetails, dense: true),
        ],
      ),
    );
  }
}
