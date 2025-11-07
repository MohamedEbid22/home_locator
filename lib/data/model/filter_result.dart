class FilterResult {
  final num? priceFrom;
  final num? priceTo;
  final num? areaFrom;
  final num? areaTo;
  final int? bedrooms;
  final int? bathrooms; // ⬅️ جديد
  final String? city;
  final String? propertyType;
  final String? status;
  final String? placeId;
  final String? sortBy;

  FilterResult({
    this.priceFrom,
    this.priceTo,
    this.areaFrom,
    this.areaTo,
    this.bedrooms,
    this.bathrooms, // ⬅️ جديد
    this.city,
    this.propertyType,
    this.status,
    this.placeId,
    this.sortBy,
  });
}
