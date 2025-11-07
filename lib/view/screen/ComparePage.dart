import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:home_locator/controller/Compare/Compare_controller.dart';
import 'package:home_locator/controller/Property/property_controller.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/data/model/filter_result.dart';
import 'package:home_locator/data/model/property_model.dart';
import 'package:home_locator/view/screen/SearchResultsPage.dart';
import 'package:home_locator/view/widget/Compare/AIAnalysisCard.dart';
import 'package:home_locator/view/widget/Compare/AmenityRow.dart';
import 'package:home_locator/view/widget/Compare/ComparisonRow.dart';
import 'package:home_locator/view/widget/Compare/ComparisonSection.dart';
import 'package:home_locator/view/widget/Compare/PropertyPickerSheet.dart';
import 'package:home_locator/view/widget/Compare/PropertySelectionCard.dart';
import 'package:home_locator/view/widget/FilterBottomSheet.dart';
import 'package:home_locator/view/widget/Home/SearchBarWithFilter.dart';

enum PropertyStatus { forSale, forRent }

enum PropertyType { villa, apartment, studio, townhouse }

extension PropertyTypeX on PropertyType {
  static PropertyType fromString(String? value) {
    switch (value?.toLowerCase()) {
      case "villa":
        return PropertyType.villa;
      case "apartment":
        return PropertyType.apartment;
      case "studio":
        return PropertyType.studio;
      case "townhouse":
        return PropertyType.townhouse;
      default:
        return PropertyType.apartment; // قيمة افتراضية
    }
  }

  String get label {
    switch (this) {
      case PropertyType.villa:
        return "Villa";
      case PropertyType.apartment:
        return "Apartment";
      case PropertyType.studio:
        return "Studio";
      case PropertyType.townhouse:
        return "Townhouse";
    }
  }
}

extension PropertyStatusX on PropertyStatus {
  static PropertyStatus fromString(String? value) {
    switch (value) {
      case "forSale":
        return PropertyStatus.forSale;
      case "forRent":
        return PropertyStatus.forRent;
      default:
        return PropertyStatus.forSale; // default
    }
  }

  String get label {
    switch (this) {
      case PropertyStatus.forSale:
        return "For Sale";
      case PropertyStatus.forRent:
        return "For Rent";
    }
  }
}

class ComparePropertiesPage extends StatefulWidget {
  const ComparePropertiesPage({super.key});

  @override
  State<ComparePropertiesPage> createState() => _ComparePropertiesPageState();
}

class _ComparePropertiesPageState extends State<ComparePropertiesPage> {
  PropertyModel? selected1;
  PropertyModel? selected2;

  final c = Get.put(PropertyController());
  final compare = Get.put(CompareController());

  Future<void> _openFilters(BuildContext context, PropertyController c) async {
    final res = await showModalBottomSheet<FilterResult>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (_) => const FilterBottomSheet(),
    );
    if (res != null) {
      await Get.to(() => SearchResultsPage(filters: res));
    }
  }

  Future<void> _pickProperty(int slot) async {
    final chosen = await showModalBottomSheet<PropertyModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PropertyPickerSheet(controller: c), // ✅ نمرر الكنترولر
    );

    if (chosen == null) return;

    setState(() {
      if (slot == 1) {
        selected1 = chosen;
      } else {
        selected2 = chosen;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bothSelected = selected1 != null && selected2 != null;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // ✅ Search ثابت فوق
            Padding(
              padding: EdgeInsets.all(16.r),
              child: SearchBarWithFilter(
                onFilterTap: () => _openFilters(context, c),
                onSearch: (txt) {
                  final newFilters = FilterResult(
                    city: txt.isEmpty ? null : txt,
                    bedrooms: c.beds,
                    bathrooms: c.baths,
                    priceFrom: c.priceFrom,
                    priceTo: c.priceTo,
                    areaFrom: c.areaFrom,
                    areaTo: c.areaTo,
                    status: c.status,
                    placeId: c.placeId,
                    sortBy: c.sortBy,
                  );

                  c.applyFilters(
                    query: newFilters.city,
                    beds: newFilters.bedrooms,
                    baths: newFilters.bathrooms,
                    priceFrom: newFilters.priceFrom,
                    priceTo: newFilters.priceTo,
                    areaFrom: newFilters.areaFrom,
                    areaTo: newFilters.areaTo,
                    status: newFilters.status,
                    sortBy: newFilters.sortBy,
                  );

                  Get.to(() => SearchResultsPage(filters: newFilters));
                },
              ),
            ),

            // ✅ باقي المحتوى Scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          Text(
                            "Compare Properties",
                            style: TextStyle(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "Select two properties to compare their features, pricing, and specifications side-by-side",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15.sp,
                              color: AppColors.primaryText,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // Selection Cards
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          PropertySelectionCard(
                            title: "Property 1",
                            accentColor: AppColors.primaryColor,
                            property: selected1,
                            onTap: () => _pickProperty(1),
                          ),
                          SizedBox(height: 16.h),
                          PropertySelectionCard(
                            title: "Property 2",
                            accentColor: AppColors.forSale,
                            property: selected2,
                            onTap: () => _pickProperty(2),
                          ),
                        ],
                      ),
                    ),

                    if (bothSelected) ...[
                      SizedBox(height: 24.h),
                      // Comparison: Details
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: ComparisonSection(
                          title: "Property Details",
                          leftLabel: "Property 1",
                          rightLabel: "Property 2",
                          rows: [
                            ComparisonRow(
                              label: "Type",
                              left:
                                  PropertyTypeX.fromString(
                                    selected1!.type,
                                  ).label,
                              right:
                                  PropertyTypeX.fromString(
                                    selected2!.type,
                                  ).label,
                            ),

                            ComparisonRow(
                              label: "Price",
                              left: selected1!.price.toString(),
                              right: selected2!.price.toString(),
                              stripe: true,
                            ),
                            ComparisonRow(
                              label: "Bedrooms",
                              left: "${selected1!.bedrooms}",
                              right: "${selected2!.bedrooms}",
                            ),
                            ComparisonRow(
                              label: "Bathrooms",
                              left: "${selected1!.bathrooms}",
                              right: "${selected2!.bathrooms}",
                              stripe: true,
                            ),
                            ComparisonRow(
                              label: "Size",
                              left: selected1!.squareMeter.toString(),
                              right: selected2!.squareMeter.toString(),
                            ),
                            ComparisonRow(
                              label: "Location",
                              left:
                                  selected1!.location.formattedAddress
                                      .toString(),
                              right:
                                  selected2!.location.formattedAddress
                                      .toString(),
                              stripe: true,
                            ),
                            ComparisonRow(
                              label: "Status",
                              left:
                                  PropertyStatusX.fromString(
                                    selected1!.status,
                                  ).label,
                              right:
                                  PropertyStatusX.fromString(
                                    selected2!.status,
                                  ).label,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // Comparison: Amenities (dummy example)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: ComparisonSection(
                          title: "Amenities",
                          leftLabel: "Property 1",
                          rightLabel: "Property 2",
                          headerLight: true,
                          rows: [
                            ...{
                              ...selected1!.amenities!,
                              ...selected2!.amenities!,
                            }.toList().asMap().entries.map((entry) {
                              final index = entry.key;
                              final amenity = entry.value;
                              return AmenityRow(
                                amenity: amenity,
                                leftHas: selected1!.amenities!.contains(
                                  amenity,
                                ),
                                rightHas: selected2!.amenities!.contains(
                                  amenity,
                                ),
                                stripe: index % 2 != 0,
                              );
                            }),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // AI Analysis
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Obx(
                          () => AIAnalysisCard(
                            text: compare.analysis.value,
                            onAskAI: () async {
                              await compare.sendData(
                                selected1?.location!.placeId?.toString(),
                                selected1?.location.formattedAddress,
                                selected1?.id.toString(),
                                selected1?.title.toString(),
                                selected1?.description?.toString(),
                                selected1?.price,
                                selected1?.bedrooms,
                                selected1?.bathrooms,
                                selected1?.squareMeter,
                                selected1?.status,
                                selected1?.type,
                                selected1?.featured,
                                selected2?.location!.placeId?.toString(),
                                selected2?.location.formattedAddress,
                                selected2?.id.toString(),
                                selected2?.title.toString(),
                                selected2?.description?.toString(),
                                selected2?.price,
                                selected2?.bedrooms,
                                selected2?.bathrooms,
                                selected2?.squareMeter,
                                selected2?.status,
                                selected2?.type,
                                selected2?.featured,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helpers
  static String _statusText(PropertyStatus s) =>
      s == PropertyStatus.forSale ? 'For Sale' : 'For Rent';

  static String _typeText(PropertyType t) {
    switch (t) {
      case PropertyType.villa:
        return 'Villa';
      case PropertyType.apartment:
        return 'Apartment';
      case PropertyType.studio:
        return 'Studio';
      case PropertyType.townhouse:
        return 'Townhouse';
    }
  }
}
