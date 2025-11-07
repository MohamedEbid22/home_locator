import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/widget/Compare/PropertyPickTile.dart';

class PropertyPickerSheet extends StatefulWidget {
  final PropertyController controller;

  const PropertyPickerSheet({super.key, required this.controller});

  @override
  State<PropertyPickerSheet> createState() => _PropertyPickerSheetState();
}

class _PropertyPickerSheetState extends State<PropertyPickerSheet> {
  late ScrollController _scrollController;
  String query = '';

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);

    // تحميل أولي
    widget.controller.loadInitial();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 100 &&
        widget.controller.canLoadMore &&
        !widget.controller.isLoadingMore.value) {
      widget.controller.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      child: Column(
        children: [
          // handle
          Container(
            margin: EdgeInsets.only(top: 12.h, bottom: 8.h),
            width: 48.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: AppColors.secondaryText.withOpacity(0.3),
              borderRadius: BorderRadius.circular(3.r),
            ),
          ),
          // search
          Padding(
            padding: EdgeInsets.all(16.r),
            child: TextField(
              onChanged: (v) {
                query = v;
                widget.controller.setSearch(v);
              },
              decoration: InputDecoration(
                hintText: "Search by name or location",
                prefixIcon: Icon(
                  Icons.search,
                  size: 22.sp,
                  color: AppColors.primaryColor,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          // list
          Expanded(
            child: Obx(() {
              final items = widget.controller.items;
              if (widget.controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.forSale),
                );
              }
              if (items.isEmpty) {
                return Center(
                  child: Text(
                    "No properties found",
                    style: TextStyle(fontSize: 16.sp),
                  ),
                );
              }

              return ListView.separated(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                itemCount:
                    items.length + (widget.controller.canLoadMore ? 1 : 0),
                separatorBuilder: (_, __) => SizedBox(height: 12.h),
                itemBuilder: (_, i) {
                  if (i == items.length) {
                    // Loader للـ infinite scroll
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: CircularProgressIndicator(
                          color: AppColors.forSale,
                        ),
                      ),
                    );
                  }
                  return PropertyPickTile(
                    property: items[i],
                    onTap:
                        () =>
                            Navigator.of(context).pop<PropertyModel>(items[i]),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
