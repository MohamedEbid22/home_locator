import 'dart:convert';
import 'package:http/http.dart' as http;

/// اقرأ المفتاح من --dart-define بدل ما تكتبه هاردكود
/// مثال التشغيل:
/// flutter run --dart-define=GOOGLE_PLACES_API_KEY=YOUR_KEY
const String kGooglePlacesApiKey = String.fromEnvironment(
  'GOOGLE_PLACES_API_KEY',
  defaultValue: '',
);

class PlacesService {
  /// يرجّع place_id باستخدام Find Place From Text
  static Future<String?> resolvePlaceId(String query) async {
    final key = kGooglePlacesApiKey;
    if (key.isEmpty) return null;

    final uri = Uri.https(
      'maps.googleapis.com',
      '/maps/api/place/findplacefromtext/json',
      {
        'input': '$query, Egypt',
        'inputtype': 'textquery',
        'fields': 'place_id',
        'language': 'en',
        'key': key,
      },
    );

    try {
      final res = await http.get(uri).timeout(const Duration(seconds: 15));
      if (res.statusCode != 200) return null;

      final j = json.decode(res.body) as Map<String, dynamic>;
      final candidates = j['candidates'] as List<dynamic>?;
      if (j['status'] == 'OK' && candidates != null && candidates.isNotEmpty) {
        return candidates.first['place_id']?.toString();
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}
