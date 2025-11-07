import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_locator/core/constant/color.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  const HomeAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      iconTheme: const IconThemeData(
        color: Colors.white, // ← غير اللون اللي عايزه هنا
      ),
      backgroundColor: AppColors.primaryColor,
      elevation: 0,
      title: Row(
        children: [
          SvgPicture.asset(
            'assets/images/logo.svg',
            height: 30.h,
            width: 30.w,
            color: Colors.white,
            semanticsLabel: 'App Logo',
          ),
          SizedBox(width: 8.w),
          Text(
            'Home Locator',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(
            Icons.notifications_none,
            color: Colors.white,
            size: 24.sp,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
