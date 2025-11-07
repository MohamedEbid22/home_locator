import 'package:get/get.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/data/services/property_service.dart';

class PropertyController extends GetxController {
  // =================== [الحالة العامة] ===================
  final items = <PropertyModel>[].obs;

  final isLoading = false.obs; // تحميل أولي أو ريفريش
  final isLoadingMore = false.obs; // تحميل إضافي (infinite scroll)
  final isApplyingFilters = false.obs; // تحميل عند تطبيق فلاتر جديدة
  final error = RxnString();

  // =================== [بلوكات الهوم] ===================
  final featured = <PropertyModel>[].obs;
  final latest = <PropertyModel>[].obs;
  final isHomeLoading = false.obs;
  final homeError = RxnString();

  // =================== [الترقيم] ===================
  int _requestSeq = 0;
  int _page = 1;
  int _totalPages = 1;
  int limit = 10; // عدد العقارات في كل صفحة

  // =================== [الفلاتر] ===================
  String? query;
  num? priceFrom, priceTo, areaFrom, areaTo;
  int? beds, baths;
  String? placeId, sortBy, status;

  bool get canLoadMore => _page < _totalPages;

  // =================== [البحث مع Debounce] ===================
  final _search = ''.obs;
  Worker? _searchDebouncer;

  bool get hasActiveFilters =>
      query != null ||
      priceFrom != null ||
      priceTo != null ||
      areaFrom != null ||
      areaTo != null ||
      beds != null ||
      baths != null ||
      placeId != null ||
      sortBy != null ||
      status != null;

  @override
  void onInit() {
    super.onInit();
    _searchDebouncer = debounce<String>(
      _search,
      (val) => applyFilters(query: val.isEmpty ? null : val),
      time: const Duration(milliseconds: 400),
    );
  }

  void setSearch(String v) => _search.value = v.trim();

  @override
  void onClose() {
    _searchDebouncer?.dispose();
    super.onClose();
  }

  // =================== [تحميل البيانات] ===================

  /// تحميل الصفحة الأولى (أو ريفريش) مع الفلاتر الحالية
  Future<void> loadInitial() async {
    final mySeq = ++_requestSeq;
    isLoading.value = true;
    error.value = null;
    _page = 1;

    try {
      final data = await PropertyService.instance.fetchProperties(
        limit: limit,
        page: _page,
        query: query,
        priceFrom: priceFrom?.toInt(),
        priceTo: priceTo?.toInt(),
        areaFrom: areaFrom?.toInt(),
        areaTo: areaTo?.toInt(),
        beds: beds,
        baths: baths,
        placeId: placeId,
        sortBy: sortBy ?? "newest",

        status: status,
      );

      if (mySeq != _requestSeq) return; // لو فيه طلب أحدث → تجاهل

      items.assignAll(data.items);
      _totalPages = data.totalPages;
    } catch (e) {
      if (mySeq != _requestSeq) return;
      error.value = e.toString();
      items.clear();
      _totalPages = 1;
    } finally {
      if (mySeq == _requestSeq) {
        isLoading.value = false;
      }
    }
  }

  /// تحميل المزيد (infinite scroll)
  Future<void> loadMore() async {
    if (isLoadingMore.value || !canLoadMore) return;

    final mySeq = ++_requestSeq;
    isLoadingMore.value = true;
    error.value = null;

    try {
      final nextPage = _page + 1;
      final data = await PropertyService.instance.fetchProperties(
        limit: limit,
        page: nextPage,
        query: query,
        priceFrom: priceFrom?.toInt(),
        priceTo: priceTo?.toInt(),
        areaFrom: areaFrom?.toInt(),
        areaTo: areaTo?.toInt(),
        beds: beds,
        baths: baths,
        placeId: placeId,
        sortBy: sortBy ?? "newest",

        status: status,
      );

      if (mySeq != _requestSeq) return;

      items.addAll(data.items);
      _page = data.currentPage;
      _totalPages = data.totalPages;
    } catch (e) {
      if (mySeq != _requestSeq) return;
      error.value = e.toString();
    } finally {
      if (mySeq == _requestSeq) {
        isLoadingMore.value = false;
      }
    }
  }

  // =================== [فلاتر] ===================
  Future<void> resetFilters() async {
    query = null;
    priceFrom = null;
    priceTo = null;
    areaFrom = null;
    areaTo = null;
    beds = null;
    baths = null;
    placeId = null;
    sortBy = null;
    status = null;
    await loadInitial();
  }

  Future<void> applyFilters({
    String? query,
    num? priceFrom,
    num? priceTo,
    num? areaFrom,
    num? areaTo,
    int? beds,
    int? baths,
    String? placeId,
    String? sortBy,
    String? status,
  }) async {
    isApplyingFilters.value = true;
    this.query = query;
    this.priceFrom = priceFrom;
    this.priceTo = priceTo;
    this.areaFrom = areaFrom;
    this.areaTo = areaTo;
    this.beds = beds;
    this.baths = baths;
    this.placeId = placeId;
    this.sortBy = sortBy;
    this.status = status;

    try {
      await loadInitial();
    } finally {
      isApplyingFilters.value = false;
    }
  }

  // =================== [بلوكات الهوم] ===================
  Future<void> loadHome() async {
    isHomeLoading.value = true;
    homeError.value = null;
    try {
      await Future.wait([loadFeatured(), loadLatest()]);
    } catch (e) {
      homeError.value = e.toString();
    } finally {
      isHomeLoading.value = false;
    }
  }

  Future<void> loadFeatured() async {
    try {
      final data = await PropertyService.instance.fetchProperties(
        limit: 10,
        page: 1,
        sortBy: 'recommended',
        status: "For Sale",
      );
      featured.assignAll(data.items);
    } catch (e) {
      homeError.value = e.toString();
      featured.clear();
    }
  }

  Future<void> loadLatest() async {
    try {
      final data = await PropertyService.instance.fetchProperties(
        limit: 10,
        page: 1,
        sortBy: 'newest',
        status: "For Sale",
      );
      latest.assignAll(data.items);
    } catch (e) {
      homeError.value = e.toString();
      latest.clear();
    }
  }

  // =================== [بحث بالـ PlaceId] ===================
  Future<void> fetchByPlaceId(String placeId) async {
    final mySeq = ++_requestSeq;
    isLoading.value = true;
    error.value = null;
    _page = 1;

    try {
      final data = await PropertyService.instance.fetchProperties(
        limit: limit,
        page: _page,
        placeId: placeId,
      );

      if (mySeq != _requestSeq) return;

      items.assignAll(data.items);
      _totalPages = data.totalPages;
      this.placeId = placeId;
    } catch (e) {
      if (mySeq != _requestSeq) return;
      error.value = e.toString();
      items.clear();
      _totalPages = 1;
    } finally {
      if (mySeq == _requestSeq) {
        isLoading.value = false;
      }
    }
  }
}
