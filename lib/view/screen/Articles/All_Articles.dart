import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_locator/controller/Articles/Articles_Controller.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/view/screen/Articles/ArticleDetailsPage.dart';
import 'package:home_locator/view/screen/SearchResultsPage.dart';
import 'package:home_locator/view/widget/Articles/Articles_Card.dart';
import '../../../core/constant/color.dart';
import '../../widget/FilterBottomSheet.dart';
import '../../widget/Home/SearchBarWithFilter.dart';

class AllArticlesPage extends StatelessWidget {
  const AllArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ArticlesController articlesController = Get.put(ArticlesController());
    final ScrollController scrollController = ScrollController();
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

    // Infinite Scroll
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        articlesController.fetchArticles(
          page: articlesController.page.value + 1,
        );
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
                if (articlesController.articles.isEmpty &&
                    articlesController.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.forSale),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    await articlesController.fetchArticles(page: 1);
                  },
                  child: ListView.builder(
                    controller: scrollController,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    itemCount:
                        articlesController.articles.length +
                        (articlesController.hasMore.value ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index < articlesController.articles.length) {
                        final article = articlesController.articles[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: ArticlesCard(
                            article: article,
                            onTap: () {
                              Get.to(
                                () => ArticleDetailsPage(article: article),
                              );
                            },
                          ),
                        );
                      } else {
                        // Loader في آخر القائمة للـ infinite scroll
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.forSale,
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
