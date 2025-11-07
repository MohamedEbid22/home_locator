import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/view/widget/Home/HomeAppBar.dart';
import 'package:home_locator/view/widget/Properties/PropertyList.dart';

class SearchResultsPage extends StatelessWidget {
  final FilterResult filters;
  final PropertyController c = Get.find<PropertyController>();

  SearchResultsPage({super.key, required this.filters});

  @override
  Widget build(BuildContext context) {
    // 🟢 أول ما الصفحة تفتح، نبدأ تحميل البيانات الجديدة بناءً على الفلاتر
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      c.isLoading.value = true; // بدء حالة اللودينج

      await c.applyFilters(
        query: filters.city,
        beds: filters.bedrooms,
        priceFrom: filters.priceFrom,
        priceTo: filters.priceTo,
        areaFrom: filters.areaFrom,
        areaTo: filters.areaTo,
        baths: filters.bathrooms,
        status: filters.status,
        sortBy: filters.sortBy,
      );

      c.isLoading.value = false; // انتهاء حالة اللودينج
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: HomeAppBar(),
      body: Obx(() {
        // 🟡 حالة التحميل
        if (c.isLoading.value) {
          return const Center(
            child: SpinKitFadingCube(color: AppColors.primaryColor, size: 50.0),
          );
        }

        // 🔴 حالة الخطأ
        if (c.error.value != null && c.items.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => c.loadInitial(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 40,
                  color: Colors.redAccent,
                ),
                SizedBox(height: 12.h),
                Text(
                  'حدث خطأ:\n${c.error.value!}',
                  textAlign: TextAlign.center,
                ),
                ElevatedButton(
                  onPressed: () => c.loadInitial(),
                  child: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          );
        }

        // ⚪ حالة عدم وجود نتائج
        if (!c.isLoading.value && c.items.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => c.loadInitial(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                height:
                    MediaQuery.of(context).size.height *
                    0.8, // علشان نضمن النص في النص
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.search_off,
                        size: 60,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 16.h),
                      const Text(
                        'No Results Found',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                      if (c.hasActiveFilters) ...[
                        SizedBox(height: 25.h),
                        OutlinedButton.icon(
                          onPressed: () => c.resetFilters(),
                          icon: const Icon(
                            Icons.refresh,
                            size: 22,
                            color: AppColors.forSale,
                          ),
                          label: const Text(
                            'Reset Filters',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.forSale,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        // ✅ عرض النتائج
        return RefreshIndicator(
          onRefresh: () => c.loadInitial(),
          child: NotificationListener<ScrollNotification>(
            onNotification: (sn) {
              if (sn.metrics.pixels >= sn.metrics.maxScrollExtent - 200 &&
                  c.canLoadMore &&
                  !c.isLoadingMore.value) {
                c.loadMore();
              }
              return false;
            },
            child: PropertyList(
              items: c.items,
              onTap:
                  (p) => Get.toNamed(
                    "/PropertyDetailsPage",
                    arguments: {"property": p}, // ← ابعت الكائن كامل للتفاصيل
                  ),
              appendLoader: c.isLoadingMore.value && c.canLoadMore,
            ),
          ),
        );
      }),
    );
  }
}
