import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class SearchBarWithFilter extends StatefulWidget {
  final Function(String)? onSearch;
  final VoidCallback? onFilterTap;

  const SearchBarWithFilter({super.key, this.onSearch, this.onFilterTap});

  @override
  State<SearchBarWithFilter> createState() => _SearchBarWithFilterState();
}

class _SearchBarWithFilterState extends State<SearchBarWithFilter> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onSubmitted: (v) => widget.onSearch?.call(v.trim()),
      decoration: InputDecoration(
        hintText: "Search city, area or property",
        prefixIcon: Icon(Icons.search, size: 24.sp),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // زرار X لمسح النص
            // زرار X لمسح النص
            if (_controller.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _controller.clear();
                  FocusScope.of(context).unfocus(); // يقفل الكيبورد
                  setState(() {}); // تحديث عشان يختفي الزرار
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(
                      0.2,
                    ), // خلفية شفافة
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close,
                    size: 16.sp,
                    color: AppColors.primaryColor, // أيقونة بنفس اللون الأساسي
                  ),
                ),
              ),

            SizedBox(width: 8.w),
            // زرار الفلتر
            GestureDetector(
              onTap: widget.onFilterTap,
              child: Icon(
                Icons.filter_list,
                size: 24.sp,
                color: AppColors.forSale,
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: EdgeInsets.symmetric(vertical: 0.h, horizontal: 16.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (_) => setState(() {}), // تحديث الحالة لما المستخدم يكتب
    );
  }
}
