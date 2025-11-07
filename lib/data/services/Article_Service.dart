import 'dart:convert';
import 'package:home_locator/data/model/Article_model.dart';
import 'package:http/http.dart' as http;

class ArticleService {
  static Future<List<Article>> fetchArticles({int? page, int? limit}) async {
    try {
      final queryParams = {
        if (page != null) 'page': page.toString(),
        if (limit != null) 'limit': limit.toString(),
      };

      final uri = Uri.https(
        "www.homelocator.net",
        "/api/articles",
        queryParams.isNotEmpty ? queryParams : null,
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data["items"] as List;
        return items.map((e) => Article.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load articles");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }
}
