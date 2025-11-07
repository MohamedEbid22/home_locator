import 'package:get/get.dart';
import 'package:home_locator/data/model/Article_model.dart';
import 'package:home_locator/data/services/Article_Service.dart';

class ArticlesController extends GetxController {
  var articles = <Article>[].obs;
  var isLoading = false.obs;
  var errorMessage = "".obs;

  var page = 1.obs;
  var hasMore = true.obs;
  final int limit = 5; // عدد المقالات في كل صفحة

  @override
  void onInit() {
    super.onInit();
    fetchArticles(page: 1);
  }

  // ✅ جلب المقالات مع دعم pagination
  Future<void> fetchArticles({int page = 1}) async {
    if (!hasMore.value && page != 1) return;

    try {
      isLoading.value = true;
      errorMessage.value = "";

      final data = await ArticleService.fetchArticles(page: page, limit: limit);

      if (data.isEmpty) {
        hasMore.value = false;
      } else {
        if (page == 1) {
          articles.assignAll(data);
        } else {
          // ✅ فلترة المقالات الجديدة لتجنب التكرار
          final newArticles =
              data
                  .where((a) => articles.indexWhere((e) => e.id == a.id) == -1)
                  .toList();
          articles.addAll(newArticles);
        }
        this.page.value = page;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // ✅ تحديث اللايكات باستخدام copyWith
  void updateLikes(String id) {
    final index = articles.indexWhere((a) => a.id == id);
    if (index != -1) {
      articles[index] = articles[index].copyWith(
        likes: articles[index].likes + 1,
      );
    }
  }
}
