import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CompareController extends GetxController {
  var analysis = "اضغط على الزر لبدء التحليل".obs;

  Future<void> sendData(
    place_id1,
    formatted_address1,
    _id1,
    title1,
    description1,
    price1,
    bedrooms1,
    bathrooms1,
    squareMeter1,
    status1,
    type1,
    featured1,
    place_id2,
    formatted_address2,
    _id2,
    title2,
    description2,
    price2,
    bedrooms2,
    bathrooms2,
    squareMeter2,
    status2,
    type2,
    featured2,
  ) async {
    final url = Uri.parse("https://www.homelocator.net/api/compare");

    final data = [
      {
        "location": {
          "place_id": place_id1,
          "formatted_address": formatted_address1,
        },

        "title": title1,
        "description": description1,
        "price": price1,
        "bedrooms": bedrooms1,
        "bathrooms": bathrooms1,
        "squareMeter": squareMeter1,
        "status": status1,
        "type": type1,
        "featured": featured1,
      },
      {
        "location": {
          "place_id": place_id2,
          "formatted_address": formatted_address2,
        },

        "title": title2,
        "description": description2,
        "price": price2,
        "bedrooms": bedrooms2,
        "bathrooms": bathrooms2,
        "squareMeter": squareMeter2,
        "status": status2,
        "type": type2,
        "featured": featured2,
      },
    ];

    try {
      analysis.value = "الرجاء الانتظار قليلا جارٍ التحليل ... ";

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "prompt":
              " قارن بين العقارين بالعربي بتقسيمة احترافي بلاش جدول قارن علطول بدون ذكر اي شي قبل المقارنه مقارنت كل شي في كلا العقارين و انه الافضل من حيث كل شي ب التفاصيل: " +
              jsonEncode(data),
        }),
      );

      if (response.statusCode == 200) {
        print("✅ Data sent successfully: ${response.body}");
        analysis.value = response.body;
      } else {
        analysis.value = "❌ حدث خطأ: ${response.statusCode}";
      }
    } catch (e) {
      analysis.value = "⚠️ خطأ في الاتصال: $e";
    }
  }
}
