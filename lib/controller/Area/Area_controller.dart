import 'package:get/get.dart';
import 'package:home_locator/data/model/Area_model.dart';
import 'package:home_locator/data/services/Area_service.dart';

class AreaController extends GetxController {
  var areas = <Area>[].obs;
  var isLoading = false.obs;
  var hasMore = true.obs;
  var hasError = false.obs; // ✅ أضفنا دا
  var currentPage = 1;

  final int limit = 5;
  String currentQuery = "";
  String? currentPlaceId;

  @override
  void onInit() {
    super.onInit();
    fetchAreas(reset: true);
  }

  Future<void> fetchAreas({
    bool reset = false,
    String? query,
    String? placeId,
  }) async {
    if (isLoading.value) return;

    if (reset) {
      currentPage = 1;
      hasMore.value = true;
      areas.clear();
      currentQuery = query ?? "";
      currentPlaceId = placeId;
      hasError.value = false;
    }

    if (!hasMore.value) return;

    isLoading.value = true;
    try {
      final newAreas = await AreaService.fetchAreas(
        page: currentPage,
        limit: limit,
        query: currentQuery,
        placeId: currentPlaceId,
      );

      if (newAreas.isEmpty) {
        hasMore.value = false;
      } else {
        areas.addAll(newAreas as Iterable<Area>);
        currentPage++;
      }

      hasError.value = false;
    } catch (e) {
      hasError.value = true; // ✅ لو حصل خطأ
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
