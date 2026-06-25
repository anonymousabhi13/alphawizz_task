import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_spacing.dart';
import 'banner_indicator.dart';

class PromoBannerSlider extends StatefulWidget {
  const PromoBannerSlider({super.key});

  @override
  State<PromoBannerSlider> createState() => _PromoBannerSliderState();
}

class _PromoBannerSliderState extends State<PromoBannerSlider> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  Timer? _timer;

  final List<PromoData> _promos = [
    PromoData(
      title: 'Big Sale',
      subtitle: 'Up to 50%',
      footer: 'Happening Now',
      imageUrl: 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?q=80&w=600&auto=format&fit=crop',
    ),
    PromoData(
      title: 'Mega Deal',
      subtitle: 'Up to 60%',
      footer: 'Limited Time Only',
      imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?q=80&w=600&auto=format&fit=crop',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_pageController.hasClients) {
        final nextIndex = (_currentIndex + 1) % _promos.length;
        _pageController.animateToPage(
          nextIndex,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 155.h,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: _promos.length,
            itemBuilder: (context, index) {
              final promo = _promos[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md + 4.w),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFEAA624), // Yellow gold
                        Color(0xFFE38E16), // Darker warm orange/yellow
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Stack(
                    children: [
                      // Decorative background circular waves
                      Positioned(
                        left: -30.w,
                        bottom: -50.h,
                        child: Container(
                          width: 150.r,
                          height: 150.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 80.w,
                        top: -40.h,
                        child: Container(
                          width: 130.r,
                          height: 130.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 40.w,
                        top: 20.h,
                        child: Container(
                          width: 80.r,
                          height: 80.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.04),
                          ),
                        ),
                      ),
                      
                      // Content Row
                      Row(
                        children: [
                          // Left side text contents
                          Expanded(
                            flex: 5,
                            child: Padding(
                              padding: EdgeInsets.only(left: 20.w, top: 20.h, bottom: 20.h),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    promo.title,
                                    style: TextStyle(
                                      fontSize: 26.sp,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  SizedBox(height: 2.h),
                                  Text(
                                    promo.subtitle,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white.withOpacity(0.95),
                                    ),
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    promo.footer,
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white.withOpacity(0.85),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          // Right side female model image
                          Expanded(
                            flex: 4,
                            child: Align(
                              alignment: Alignment.bottomRight,
                              child: Image.network(
                                promo.imageUrl,
                                fit: BoxFit.contain,
                                alignment: Alignment.bottomCenter,
                                height: 145.h,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  color: Colors.transparent,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 10.h),
        // Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _promos.length + 1, // Draw 3 indicators to match screenshot
            (index) {
              final isSelected = index == _currentIndex;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                height: 5.h,
                width: isSelected ? 12.w : 5.w,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : const Color(0xFFD6DBE4),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class PromoData {
  final String title;
  final String subtitle;
  final String footer;
  final String imageUrl;

  PromoData({
    required this.title,
    required this.subtitle,
    required this.footer,
    required this.imageUrl,
  });
}
