import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_locator/core/constant/color.dart';

class AutoScrollCarousel extends StatefulWidget {
  final List<String> images;
  final Duration autoScrollInterval;
  final bool useNetworkImages;
  final bool showIndicators;
  final List<VoidCallback>? onImageTap; // إضافة callback للضغط على الصور

  const AutoScrollCarousel({
    Key? key,
    required this.images,
    this.autoScrollInterval = const Duration(seconds: 3),
    this.useNetworkImages = false,
    this.showIndicators = true,
    this.onImageTap, // قائمة من الـ callbacks
  }) : super(key: key);

  @override
  _AutoScrollCarouselState createState() => _AutoScrollCarouselState();
}

class _AutoScrollCarouselState extends State<AutoScrollCarousel> {
  late final PageController _pageController;
  Timer? _timer;
  int _current = 0;
  bool _isUserInteracting = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(widget.autoScrollInterval, (_) {
      if (!_isUserInteracting && widget.images.isNotEmpty) {
        _current = (_current + 1) % widget.images.length;
        _pageController.animateToPage(
          _current,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _stopAutoScroll() {
    _timer?.cancel();
  }

  Widget _buildImage(String src, int index) {
    return GestureDetector(
      onTap: () {
        // استدعاء الـ callback الخاص بالصورة
        if (widget.onImageTap != null && widget.onImageTap!.length > index) {
          widget.onImageTap![index]();
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10.r,
              spreadRadius: 2.r,
              offset: Offset(0, 5.h),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child:
              widget.useNetworkImages
                  ? Image.network(
                    src,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  )
                  : Image.asset(src, fit: BoxFit.cover, width: double.infinity),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return SizedBox(
        height: 10.h,
        child: const Center(child: Text('No images')),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 120.h,
          child: GestureDetector(
            onPanDown: (_) {
              _isUserInteracting = true;
              _stopAutoScroll();
            },
            onPanCancel: () {
              _isUserInteracting = false;
              _startAutoScroll();
            },
            onPanEnd: (_) {
              _isUserInteracting = false;
              Future.delayed(const Duration(milliseconds: 500), () {
                if (!_isUserInteracting) _startAutoScroll();
              });
            },
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.images.length,
              onPageChanged: (index) {
                setState(() => _current = index);
                if (!_isUserInteracting) {
                  _stopAutoScroll();
                  _startAutoScroll();
                }
              },
              itemBuilder: (context, index) {
                final src = widget.images[index];
                return _buildImage(src, index);
              },
            ),
          ),
        ),

        /// المؤشرات تحت الكاروسيل
        if (widget.showIndicators)
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.images.length, (index) {
                final isActive = index == _current;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  width: isActive ? 20.w : 8.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.forSale : Colors.black26,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }
}
