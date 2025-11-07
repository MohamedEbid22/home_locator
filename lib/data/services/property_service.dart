import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/property_model.dart';

class PropertyService {
  PropertyService._();
  static final instance = PropertyService._();

  static const String _host = 'www.homelocator.net';
  static const String _path = '/api/properties';

  /// يبني كويري باراميترز بدون القيم الفارغة
  Map<String, String?> _buildParams({
    int? limit,
    int? page,
    String? query,
    num? priceFrom,
    num? priceTo,
    num? areaFrom,
    num? areaTo,
    int? beds,
    int? baths,
    String? placeId,
    String? sortBy, // newest | price_asc | ...
    String? status, // For Sale | For Rent
  }) {
    final Map<String, String?> p = {
      'limit': limit?.toString(),
      'page': page?.toString(),
      'query': (query != null && query.trim().isNotEmpty) ? query : null,
      'price_from': priceFrom?.toString(),
      'price_to': priceTo?.toString(),
      'area_from': areaFrom?.toString(),
      'area_to': areaTo?.toString(),
      'beds': beds?.toString(),
      'baths': baths?.toString(),
      'place_id':
          (placeId != null && placeId.trim().isNotEmpty) ? placeId : null,
      'sort_by': sortBy,
      'status': status,
    };
    // احذف null
    return p..removeWhere((k, v) => v == null);
  }

  Future<PaginatedProperties> fetchProperties({
    int limit = 5,
    int page = 1,
    String? query,
    int? priceFrom,
    int? priceTo,
    int? areaFrom,
    int? areaTo,
    int? beds,
    int? baths,
    String? placeId,
    String? sortBy,
    String? status,
  }) async {
    final params = _buildParams(
      limit: limit,
      page: page,
      query: query,
      priceFrom: priceFrom,
      priceTo: priceTo,
      areaFrom: areaFrom,
      areaTo: areaTo,
      beds: beds,
      baths: baths,
      placeId: placeId,
      sortBy: sortBy,
      status: status,
    );

    final uri = Uri.https(_host, _path, params.isEmpty ? null : params);

    final res = await http.get(uri).timeout(const Duration(seconds: 20));

    if (res.statusCode == 200) {
      // بعض السيرفرات ممكن ترجع "Request successful..." قبل/بعد JSON (نادر)
      // نحاول نلقط أول/آخر {} ونفك JSON بأمان.
      String body = res.body.trim();

      int start = body.indexOf('{');
      int end = body.lastIndexOf('}');
      if (start != -1 && end != -1 && end >= start) {
        body = body.substring(start, end + 1);
      }

      final jsonMap = json.decode(body) as Map<String, dynamic>;
      return PaginatedProperties.fromJson(jsonMap);
    } else {
      throw Exception('HTTP ${res.statusCode}: ${res.reasonPhrase}');
    }
  }
}
