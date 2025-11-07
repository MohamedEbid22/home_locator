import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Area/Area_controller.dart';
import 'package:home_locator/controller/Articles/Articles_Controller.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/view/screen/Articles/ArticleDetailsPage.dart';
import 'package:home_locator/view/screen/ErrorView.dart';
import 'package:home_locator/view/screen/SearchResultsPage.dart';
import 'package:home_locator/view/widget/Articles/Articles_Card.dart';
import 'package:home_locator/view/widget/FilterBottomSheet.dart';
import 'package:home_locator/view/widget/Home/AutoScrollCarousel.dart';
import 'package:home_locator/view/widget/Home/CityChips.dart';
import 'package:home_locator/view/widget/Home/HomeAppBar.dart';
import 'package:home_locator/view/widget/Home/PropertyHorizontalList.dart';
import 'package:home_locator/view/widget/Home/PropertyVerticalList.dart';
import 'package:home_locator/view/widget/Home/SearchBarWithFilter.dart';
import 'package:home_locator/view/widget/Home/SectionTitle.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(AreaController());
  final c = Get.put(PropertyController());
  final ArticlesController articlesController = Get.put(ArticlesController());

  // 🔹 BottomSheet الفلترة
  Future<void> _openFilters(BuildContext context, PropertyController c) async {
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

  // 🔹 تحميل كل البيانات عند الضغط على Retry
  Future<void> _retryAll() async {
    await Future.wait([
      controller.fetchAreas(reset: true),
      c.loadHome(),
      articlesController.fetchArticles(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    // 🔹 تحميل أولي للبيانات بعد فتح الصفحة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (c.featured.isEmpty && c.latest.isEmpty && !c.isHomeLoading.value) {
        c.loadHome();
      }
      if (controller.areas.isEmpty && !controller.isLoading.value) {
        controller.fetchAreas(reset: true);
      }
      if (articlesController.articles.isEmpty &&
          !articlesController.isLoading.value) {
        articlesController.fetchArticles();
      }
    });

    return GestureDetector(
      onTap:
          () => FocusScope.of(context).unfocus(), // يقفل الكيبورد لما تضغط برا
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F6F6),
        appBar: HomeAppBar(),
        body: Obx(() {
          // ✅ الحالات العامة
          final isAllLoading =
              c.isHomeLoading.value ||
              controller.isLoading.value ||
              articlesController.isLoading.value;

          final anyError =
              c.homeError.value != null ||
              controller.hasError?.value == true ||
              articlesController.errorMessage.isNotEmpty;

          final nothingLoadedYet =
              (controller.areas.isEmpty) ||
              (c.featured.isEmpty && c.latest.isEmpty) ||
              (articlesController.articles.isEmpty);

          // ✅ حالة الخطأ العام
          if (anyError) {
            return ErrorView(
              message: "An error occurred while loading data Try again.",
              onRetry: _retryAll,
            );
          }

          // ✅ حالة التحميل الأولي الكامل
          if (isAllLoading && nothingLoadedYet) {
            return const Center(
              child: SpinKitFadingCube(
                color: AppColors.primaryColor,
                size: 50.0,
              ),
            );
          }

          // ✅ المحتوى الكامل
          final content = RefreshIndicator(
            onRefresh: _retryAll,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 شريط البحث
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

                    // 🔹 سلايدر
                    const SectionTitle(
                      title_first: 'Explore',
                      title_sucond: ' Now',
                    ),
                    AutoScrollCarousel(
                      images: [
                        'assets/images/home111.png',
                        'assets/images/home2.png',
                        'assets/images/home3.png',
                        'assets/images/home4.png',
                        'assets/images/home5.png',
                        'assets/images/home6.png',
                      ],
                      autoScrollInterval: Duration(seconds: 3),
                      useNetworkImages: false,
                      onImageTap: [
                        // صورة 1 - القاهرة
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                        // صورة 2 - الإسكندرية
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                        // صورة 3 - الجيزة
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                        // صورة 4 - المنصورة
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                        // صورة 5 - طنطا
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                        // صورة 6 - أسيوط
                        () {
                          Get.toNamed("/AllPropertiesPage");
                        },
                      ],
                    ),

                    // 🔹 المدن
                    const SectionTitle(
                      title_first: 'Top',
                      title_sucond: ' Cities',
                    ),
                    CityChips(
                      items: controller.areas.map((a) => a.name).toList(),
                      onTap: (city) {
                        final index = controller.areas.indexWhere(
                          (a) => a.name == city,
                        );
                        if (index != -1) {
                          final placeId = controller.areas[index].placeId;
                          Get.toNamed(
                            "/AllPropertiesPage",
                            arguments: {"place_id": placeId},
                          );
                        }
                      },
                    ),

                    // 🔹 العقارات المميزة
                    const SectionTitle(
                      title_first: 'Recommended',
                      title_sucond: ' Properties',
                    ),
                    PropertyHorizontalList(
                      properties: c.featured,
                      onDetails:
                          (p) => Get.toNamed(
                            "/PropertyDetailsPage",
                            arguments: {"property": p},
                          ),
                    ),

                    SizedBox(height: 10.h),

                    // 🔹 المقالات
                    const SectionTitle(
                      title_first: 'Top',
                      title_sucond: ' Articles',
                    ),
                    SizedBox(
                      height: 275.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: articlesController.articles.length,
                        itemBuilder: (context, index) {
                          final article = articlesController.articles[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              left: index == 0 ? 16 : 0,
                              right: 12,
                            ),
                            child: SizedBox(
                              width: 320.w,
                              child: ArticlesCard(
                                article: article,
                                onTap:
                                    () => Get.to(
                                      () =>
                                          ArticleDetailsPage(article: article),
                                    ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );

          // ✅ Overlay لودنج خفيف أثناء تحميل جديد
          return Stack(
            children: [
              content,
              if (isAllLoading)
                Positioned.fill(
                  child: IgnorePointer(
                    ignoring: true,
                    child: Container(
                      color: Colors.white.withOpacity(0.5),
                      child: const Center(
                        child: SpinKitFadingCube(
                          color: AppColors.primaryColor,
                          size: 50.0,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }
}
