import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_locator/core/constant/color.dart';
import 'package:home_locator/view/widget/BottomContactBar.dart';
import 'package:home_locator/view/widget/PropertySpecsRow.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:home_locator/data/model/property_model.dart';

class PropertyDetailsPage extends StatefulWidget {
  final PropertyModel property;
  const PropertyDetailsPage({super.key, required this.property});

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  int _currentImageIndex = 0;
  bool _isExpanded = false;

  // كوّن قائمة صور من الـ API (cover + images[])
  List<String> get _images {
    final urls = <String>[];
    final cover = widget.property.coverImage?.url ?? '';
    if (cover.isNotEmpty) urls.add(cover);
    for (final img in widget.property.images) {
      final u = img.url;
      if (u.isNotEmpty) urls.add(u);
    }
    return urls;
  }

  // فورمات بسيط للسعر: 1200000 -> 1,200,000
  String _fmt(num? n) {
    if (n == null) return '0';
    final s = n.toStringAsFixed(0);
    final buf = StringBuffer();
    int count = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      buf.write(s[i]);
      count++;
      if (count == 3 && i != 0) {
        buf.write(',');
        count = 0;
      }
    }
    return buf.toString().split('').reversed.join();
  }

  void _showFullImage(String imageUrl) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Scaffold(
          backgroundColor: Colors.black.withOpacity(0.95),
          body: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Center(
              child: InteractiveViewer(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.property;
    final address = p.location.formattedAddress ?? '';
    final price = _fmt(p.price);
    final desc = (p.description ?? '').trim();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      bottomNavigationBar: BottomContactBar(
        phone: "+201080037830", // "01xxxxxxxxx"
        whatsapp: "+201080037830", // "201xxxxxxxxx"
        primary: AppColors.primaryColor,
        whatsappMessage: "Hi, I'm interested in ${p.title}" + p.coverImage!.url,
        accent: AppColors.forSale,
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8.r),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black45,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        actions: [
          _iconCircle(Icons.favorite_border),
          SizedBox(width: 8.w),
          _iconCircle(Icons.share),
          SizedBox(width: 8.w),
        ],
      ),
      extendBodyBehindAppBar: true,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageCarousel(),
            _buildSectionPadding([
              _buildPriceAndDescription(
                priceText: "EGP $price",
                description: desc.isEmpty ? "No description available." : desc,
                statusText: p.status ?? "Negotiable",
                title: p.title,
                address: address,
                beds: p.bedrooms.toString(),
                baths: p.bathrooms.toString(),
                area: p.squareMeter.toString(),
              ),

              SizedBox(height: 10.h),

              const Divider(height: 32),
              _buildPropertyFeaturesSection(amenities: p.amenities),
              SizedBox(height: 10.h),

              const Divider(height: 32),
              SizedBox(height: 10.h),

              _buildSectionTitle("Location"),
              SizedBox(height: 10.h),
              _buildMapFromPlaceId(
                placeId: p.location.placeId, // ← الـ Place ID من الـ model
                fallbackAddress:
                    p
                        .location
                        .formattedAddress, // اختياري للعرض والـ open-in-maps
              ),

              SizedBox(height: 10.h),
              SizedBox(height: 10.h),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel() {
    final images = _images;

    return Stack(
      children: [
        // ✅ الصور + Hero Animation
        Hero(
          tag: widget.property.id,
          child:
              images.isNotEmpty
                  ? CarouselSlider(
                    items:
                        images
                            .map(
                              (url) => GestureDetector(
                                onTap: () => _showFullImage(url),
                                child: Image.network(
                                  url,
                                  height: 300.h,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                            .toList(),
                    options: CarouselOptions(
                      height: 300.h,
                      viewportFraction: 1,
                      autoPlay: true,
                      onPageChanged: (index, reason) {
                        setState(() => _currentImageIndex = index);
                      },
                    ),
                  )
                  : Container(
                    height: 300.h,
                    width: double.infinity,
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 60.sp,
                      color: Colors.grey,
                    ),
                  ),
        ),

        // ✅ Indicator
        if (images.isNotEmpty)
          Positioned(
            bottom: 15.h,
            right: 0,
            left: 200,
            child: Center(
              child: AnimatedSmoothIndicator(
                activeIndex: _currentImageIndex,
                count: images.length,
                effect: WormEffect(
                  dotHeight: 8.h,
                  dotWidth: 8.h,
                  activeDotColor: Colors.white,
                  dotColor: const Color.fromARGB(106, 255, 255, 255),
                ),
              ),
            ),
          ),

        // ✅ بطاقة نوع العقار
        if (widget.property.type != null)
          Positioned(
            bottom: 8.h,
            left: 16.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: const Color.fromARGB(94, 0, 0, 0),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on, size: 14.sp, color: Colors.white),
                  SizedBox(width: 6.w),
                  Text(
                    (widget.property.location.formattedAddress ?? "")
                        .split(',')
                        .first
                        .trim(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ✨ أضف هنا الدالة
  bool _isTextOverflow(
    String text,
    TextStyle style,
    double maxWidth, {
    int maxLines = 3,
  }) {
    final span = TextSpan(text: text, style: style);
    final tp = TextPainter(
      text: span,
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: maxWidth);
    return tp.didExceedMaxLines;
  }

  Widget _buildPriceAndDescription({
    required String priceText,
    required String description,
    required String statusText,
    required String title,
    required String beds,
    required String baths,
    required String area,
    required String address,
  }) {
    final textStyle = TextStyle(fontSize: 14.sp, color: AppColors.primaryText);
    final maxWidth = MediaQuery.of(context).size.width - 32.w; // حسب المساحة

    final bool isOverflow = _isTextOverflow(description, textStyle, maxWidth);

    final String displayedDescription =
        _isExpanded
            ? description
            : (isOverflow
                ? '${description.substring(0, description.length > 180 ? 180 : description.length)}...'
                : description);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🏡 العنوان
        Directionality(
          textDirection:
              _isArabic(title) ? TextDirection.rtl : TextDirection.ltr,
          child: Text(
            title,
            textAlign:
                _isArabic(title) ? TextAlign.right : TextAlign.left, // 🔑
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
        ),

        SizedBox(height: 4.h),
        Text(
          address,
          style: TextStyle(color: AppColors.secondaryText, fontSize: 12.sp),
        ),
        SizedBox(height: 15.h),

        PropertySpecsRow(beds: beds, baths: baths, area: area),
        SizedBox(height: 15.h),

        Text(
          "Total Price",
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.forSale,
          ),
        ),
        SizedBox(height: 5.h),

        Row(
          children: [
            Text(
              priceText,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
            const Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.forSale.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.forSale),
              ),
              child: Text(
                statusText,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.forSale,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 12.h),
        Divider(color: Colors.grey[300], thickness: 1),
        SizedBox(height: 10.h),

        _buildSectionTitle("Description"),
        SizedBox(height: 10.h),

        Directionality(
          textDirection:
              _isArabic(displayedDescription)
                  ? TextDirection.rtl
                  : TextDirection.ltr,
          child: Text(displayedDescription, style: textStyle),
        ),

        // زر اقرأ المزيد حسب overflow
        if (isOverflow)
          GestureDetector(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment:
                  _isArabic(description)
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.end,
              children: [
                Text(
                  _isArabic(description)
                      ? (_isExpanded ? "اقرأ أقل" : "اقرأ المزيد")
                      : (_isExpanded ? "Read less" : "Read more"),
                  style: TextStyle(
                    color: AppColors.forRentAlt,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // 🔹 الدالة
  bool _isArabic(String text) {
    final arabicRegex = RegExp(r'[\u0600-\u06FF]');
    return arabicRegex.hasMatch(text);
  }

  // ---------- Features (ديناميك من amenities) ----------

  // خريطة أيقونات للأمينيتز الشائعة
  static const Map<String, IconData> _amenityIcons = {
    'fitness-center': Icons.fitness_center,
    'sauna': Icons.spa,
    'swimming-pool': Icons.pool,
    'hot-tub': Icons.hot_tub,
    'pergola': Icons.house_siding,
    'outdoor-kitchen': Icons.outdoor_grill,
    'fire-pit': Icons.local_fire_department,
    'bbq-area': Icons.outdoor_grill,
    'courtyard': Icons.park,
    'gazebo': Icons.deck,
    'kitchen': Icons.kitchen,
    'gourmet-kitchen': Icons.kitchen,
    'putting-green': Icons.golf_course,
    'tennis-court': Icons.sports_tennis,
    'yoga-studio': Icons.self_improvement,
    'gated': Icons.lock_outline,
    'cameras': Icons.videocam_outlined,
    'security': Icons.security,
    'intercom': Icons.record_voice_over,
    'doorman': Icons.support_agent,
    'smoke-detectors': Icons.warning_amber_rounded,
    'sprinklers': Icons.water_damage_outlined,
    'alarm': Icons.alarm,
    'attic-storage': Icons.inventory,
    'game-room': Icons.sports_esports,
    'water-feature': Icons.water,
    'steam-room': Icons.spa,
  };

  // تحويل slug لعنوان مقروء: "hot-tub" -> "Hot Tub"
  String _amenityLabel(String slug) {
    final s = slug.replaceAll('-', ' ').trim();
    if (s.isEmpty) return slug;
    return s
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
  }

  Widget _buildPropertyFeaturesSection({required List<String> amenities}) {
    final amenityWidgets =
        amenities
            .map((slug) {
              final icon = _amenityIcons[slug] ?? Icons.check_circle_outline;
              final label = _amenityLabel(slug);
              return _buildFeatureItem(icon, label, "✓");
            })
            .take(18) // قص عدد العناصر عشان شكل الـ UI
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("Features"),
        SizedBox(height: 12.h),
        Center(
          child: Wrap(
            spacing: 12.w,
            runSpacing: 12.h,
            children: [...amenityWidgets],
          ),
        ),
        if (amenityWidgets.isEmpty) ...[
          SizedBox(height: 8.h),
          Text(
            "No amenities listed.",
            style: TextStyle(color: Colors.grey[600], fontSize: 12.sp),
          ),
        ],
      ],
    );
  }

  Widget _buildFeatureItem(IconData icon, String label, String number) {
    return Container(
      width: 90.w,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: AppColors.forSale.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16.sp, color: AppColors.forSale),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            number,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  String kPlacesApiKey = "AIzaSyDu6_uUZ8BJy9FJlyj-3On2y2y75oeMbtc";
  final Map<String, Future<LatLng>> _placeCache = {};

  Future<LatLng> _getLatLngCached(String placeId) {
    return _placeCache.putIfAbsent(
      placeId,
      () => _fetchLatLngFromPlaceId(placeId),
    );
  }

  Widget _buildMapFromPlaceId({
    required String? placeId,
    String? fallbackAddress,
  }) {
    if (placeId == null || placeId.isEmpty) {
      return _mapFallbackCard(
        title: "No place_id",
        subtitle: fallbackAddress ?? "Location not available",
      );
    }

    return FutureBuilder<LatLng>(
      future: _getLatLngCached(placeId),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return _styledMapContainer(
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.forSale),
            ),
          );
        }
        if (snap.hasError || !snap.hasData) {
          return _mapFallbackCard(
            title: "Couldn’t load map",
            subtitle: "Tap to open in Google Maps",
            onTap: () => _openInMapsByQuery(fallbackAddress),
          );
        }

        final latLng = snap.data!;
        final markers = {
          Marker(
            markerId: const MarkerId("property"),
            position: latLng,
            infoWindow: InfoWindow(
              title: fallbackAddress ?? "Property Location",
            ),
          ),
        };

        return _styledMapContainer(
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: latLng,
                    zoom: 15.5,
                  ),
                  markers: markers,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  compassEnabled: false,
                  mapToolbarEnabled: true,
                ),
              ),

              // 🔹 عنوان فوق الخريطة
              Positioned(
                top: 12.h,
                left: 12.w,
                right: 12.w,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(93, 0, 0, 0),
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.white, size: 18.sp),
                      SizedBox(width: 6.w),
                      Expanded(
                        child: Text(
                          fallbackAddress ?? "Property Location",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                            color: const Color.fromARGB(255, 255, 255, 255),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🔹 زرار Open in Google Maps
              Positioned(
                bottom: 12.h,
                right: 12.w,
                child: ElevatedButton.icon(
                  onPressed: () => _openInMapsLatLng(latLng),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    elevation: 3,
                  ),
                  icon: const Icon(Icons.map, size: 18),
                  label: const Text("Open Maps"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🔹 Container موحد للاستايل
  Widget _styledMapContainer({required Widget child}) {
    return Container(
      height: 220.h,
      margin: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(16.r), child: child),
    );
  }

  Future<LatLng> _fetchLatLngFromPlaceId(String placeId) async {
    final uri = Uri.https(
      "maps.googleapis.com",
      "/maps/api/place/details/json",
      {"place_id": placeId, "fields": "geometry", "key": kPlacesApiKey},
    );
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception("Places API error: ${res.statusCode}");
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    if (data["status"] != "OK") {
      throw Exception("Places status: ${data["status"]}");
    }
    final loc = data["result"]["geometry"]["location"];
    final lat = (loc["lat"] as num).toDouble();
    final lng = (loc["lng"] as num).toDouble();
    return LatLng(lat, lng);
  }

  Widget _mapFallbackCard({
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        height: 200.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.lightBackground,
          border: Border.all(color: AppColors.secondaryText.withOpacity(0.2)),
        ),
        padding: EdgeInsets.all(12.r),
        child: Row(
          children: [
            Icon(Icons.map_outlined, size: 40.sp, color: AppColors.iconColor),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.sp,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: TextStyle(color: AppColors.secondaryText),
                  ),
                ],
              ),
            ),
            const Icon(Icons.open_in_new, color: AppColors.forSale),
          ],
        ),
      ),
    );
  }

  Future<void> _openInMapsLatLng(LatLng latLng) async {
    final url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${latLng.latitude},${latLng.longitude}",
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openInMapsByQuery(String? q) async {
    if (q == null || q.isEmpty) return;
    final url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(q)}",
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Widget _iconCircle(IconData icon) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black45,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: () {},
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildSectionPadding(List<Widget> children) {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
