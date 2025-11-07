import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/screen/Properties/All_Properties.dart';
import 'package:home_locator/view/widget/Properties/CircleIconButton.dart';
import 'package:home_locator/view/widget/Properties/CurrencyChip.dart';

class PriceAndActions extends StatelessWidget {
  final String price;
  final String currency;
  const PriceAndActions({required this.price, required this.currency});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          price,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryColor,
          ),
        ),
        SizedBox(width: 6.w),
        CurrencyChip(code: currency),
      ],
    );
  }
}
