import 'dart:convert';
import 'package:home_locator/data/model/Area_model.dart' show Area;
import 'package:http/http.dart' as http;

class AreaService {
  static const String baseUrl = "https://www.homelocator.net/api/areas";

  /// جلب الأماكن مع إمكانية تمرير page, limit, query, placeId
  static Future<List<Area>> fetchAreas({
    int? page,
    int? limit,
    String? query,
    String? placeId,
  }) async {
    final Map<String, String> queryParams = {};
    if (page != null) queryParams['page'] = page.toString();
    if (limit != null) queryParams['limit'] = limit.toString();
    if (query != null && query.isNotEmpty) queryParams['query'] = query;
    if (placeId != null && placeId.isNotEmpty) queryParams['placeId'] = placeId;

    final uri = Uri.parse(baseUrl).replace(queryParameters: queryParams);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final items = data["items"] as List<dynamic>;
      return items.map((e) => Area.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load areas (status ${response.statusCode})");
    }
  }

  /// دالة للبحث عن الأماكن باستخدام placeId فقط
  static Future<List<Area>> searchByPlaceId(String placeId) async {
    if (placeId.isEmpty) return [];
    return fetchAreas(placeId: placeId);
  }

  /// دالة للبحث عن الأماكن باستخدام اسم المنطقة فقط
  static Future<List<Area>> searchByQuery(String query) async {
    if (query.isEmpty) return [];
    return fetchAreas(query: query);
  }
}
