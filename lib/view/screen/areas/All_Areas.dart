import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Area/Area_controller.dart';
import 'package:home_locator/controller/Articles/Articles_Controller.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/view/screen/SearchResultsPage.dart';
import 'package:home_locator/view/widget/Areas/AreaCard.dart';
import '../../../core/constant/color.dart';
import '../../widget/FilterBottomSheet.dart';
import '../../widget/Home/SearchBarWithFilter.dart';

class AllAreasPage extends StatelessWidget {
  const AllAreasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AreaController());
    final scrollController = ScrollController();
    final c = Get.put(PropertyController());

    // 🔹 BottomSheet الفلترة
    Future<void> _openFilters(
      BuildContext context,
      PropertyController c,
    ) async {
      final res = await showModalBottomSheet<FilterResult>(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        builder: (_) => const FilterBottomSheet(),
      );
      if (res != null) {
        await Get.to(() => SearchResultsPage(filters: res));
      }
    }

    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        controller.fetchAreas();
      }
    });

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.r),
              child: SearchBarWithFilter(
                onFilterTap: () => _openFilters(context, c),
                onSearch: (txt) {
                  final newFilters = FilterResult(city: txt);
                  Get.to(() => SearchResultsPage(filters: newFilters));
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                if (controller.areas.isEmpty && controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.forSale),
                  );
                }

                return ListView.builder(
                  controller: scrollController,
                  itemCount:
                      controller.areas.length +
                      (controller.isLoading.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index < controller.areas.length) {
                      final area = controller.areas[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          left: 16.r,
                          right: 16.r,
                          bottom: 16.r,
                        ),
                        child: AreaCard(
                          area: area,
                          onTap: () {
                            // عند الضغط على أي منطقة، يتم التوجه للصفحة المطلوبة
                            Get.toNamed(
                              "/AllPropertiesPage",
                              arguments: {"place_id": area.placeId},
                            );
                          },
                        ),
                      );
                    } else {
                      // Loader أثناء تحميل المزيد
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.forSale,
                          ),
                        ),
                      );
                    }
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
