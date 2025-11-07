import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/screen/IntroScreen.dart';
import 'package:home_locator/view/screen/Properties/All_Properties.dart';
import 'package:home_locator/view/screen/Properties/PropertyDetails.dart';
import 'package:home_locator/view/screen/areas/All_Areas.dart';
import 'package:home_locator/view/screen/main_page.dart';

final List<GetPage> appRoutes = [
  // ✅ IntroScreen هو البداية
  GetPage(name: '/', page: () => const IntroScreen()),

  // Main Page
  GetPage(name: '/MainPage', page: () => MainPage()),

  // تفاصيل العقار
  GetPage(
    name: '/PropertyDetailsPage',
    page: () {
      final args = Get.arguments;
      final prop =
          (args is Map && args['property'] is PropertyModel)
              ? args['property'] as PropertyModel
              : null;

      if (prop == null) {
        return const Scaffold(
          body: Center(child: Text('لا توجد بيانات للعقار')),
        );
      }
      return PropertyDetailsPage(property: prop);
    },
  ),

  // كل العقارات
  GetPage(name: '/AllPropertiesPage', page: () => const AllPropertiesPage()),
  GetPage(name: '/AllAreasPage', page: () => const AllAreasPage()),
];
