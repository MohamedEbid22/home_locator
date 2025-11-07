import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/view/widget/FilterBottomSheet.dart';
import 'package:home_locator/view/widget/Home/SearchBarWithFilter.dart';
import 'package:home_locator/view/widget/Properties/PropertyList.dart';

class AllPropertiesPage extends StatelessWidget {
  const AllPropertiesPage({super.key});

  Future<void> _openFilters(BuildContext context, PropertyController c) async {
    final res = await showModalBottomSheet<FilterResult>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => const FilterBottomSheet(),
    );

    if (res != null) {
      await c.applyFilters(
        placeId: res.placeId, // أهم حاجة لو متاح
        query: res.placeId == null ? res.city : null, // fallback
        priceFrom: res.priceFrom,
        priceTo: res.priceTo,
        areaFrom: res.areaFrom,
        areaTo: res.areaTo,
        beds: res.bedrooms,
        baths: res.bathrooms,
        status: res.status,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.put(PropertyController());
    final args = Get.arguments as Map<String, dynamic>?;
    final placeId = args?['place_id'];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      c.items.clear(); // نفض الليست
      if (placeId != null) {
        c.fetchByPlaceId(placeId);
      } else {
        c.loadInitial();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (c.items.isEmpty && !c.isLoading.value) c.loadInitial();
    });

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.r),
              child: SearchBarWithFilter(
                onFilterTap: () => _openFilters(context, c),
                onSearch:
                    (txt) => c.applyFilters(query: txt.isEmpty ? null : txt),
              ),
            ),
            Expanded(
              child: Obx(() {
                // لودر أولي لو مفيش أي بيانات بعد
                if (c.isLoading.value && c.items.isEmpty) {
                  return Center(
                    child: CircularProgressIndicator(color: AppColors.forSale),
                  );
                }

                // خطأ أولي
                if (c.error.value != null && c.items.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => c.loadInitial(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(16.r),
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 40.sp,
                          color: Colors.redAccent,
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          'حدث خطأ:\n${c.error.value!}',
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12.h),
                        ElevatedButton(
                          onPressed: () => c.loadInitial(),
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                  );
                }

                // لا توجد نتائج (مش لودنج ومفيش خطأ والitems فاضية)
                if (!c.isLoading.value && c.items.isEmpty) {
                  return RefreshIndicator(
                    onRefresh: () => c.loadInitial(),
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.all(16.r),
                      children: [
                        SizedBox(height: 40.h),
                        Icon(Icons.search_off, size: 48.sp, color: Colors.grey),
                        SizedBox(height: 12.h),
                        Text(
                          'No Results Found',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                        ),

                        SizedBox(height: 8.h),
                        Text(
                          'Try adjusting the filters or searching with a different keyword.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (c.hasActiveFilters) ...[
                          SizedBox(height: 20),
                          OutlinedButton.icon(
                            onPressed: () => c.resetFilters(),
                            icon: const Icon(
                              Icons.refresh,
                              size: 20,
                              color: AppColors.forSale,
                            ),
                            label: const Text(
                              'Reset Filters',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.forSale,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AppColors.forSale,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                }

                // الحالة الطبيعية: الليست + إنفينيت سكرول
                final listView = RefreshIndicator(
                  onRefresh: () => c.loadInitial(),
                  child: NotificationListener<ScrollNotification>(
                    onNotification: (sn) {
                      if (sn.metrics.pixels >=
                              sn.metrics.maxScrollExtent - 200 &&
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
                            arguments: {"property": p}, // ← ابعت الكائن كامل
                          ),

                      appendLoader: c.isLoadingMore.value && c.canLoadMore,
                    ),
                  ),
                );

                // لو بتستخدم لودنج للفلاتر الجديدة (isApplyingFilters)، ممكن تسيب الـ Stack هنا
                return Stack(
                  children: [
                    listView,
                    if (c.isApplyingFilters.value && !c.isLoadingMore.value)
                      const Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: LinearProgressIndicator(
                          minHeight: 3,
                          color: AppColors.forSale,
                        ),
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
