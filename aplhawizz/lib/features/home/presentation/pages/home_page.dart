import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../widgets/home_header.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/promo_banner_slider.dart';
import '../widgets/services_section.dart';
import '../widgets/categories_section.dart';
import '../widgets/nearby_vendor_section.dart';
import '../widgets/home_bottom_nav.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: IndexedStack(
          index: _currentTab,
          children: [
            // Home Feed Tab (Index 0)
            _buildHomeFeed(),
            
            // Categories Tab (Index 1)
            const _DemoTabPlaceholder(title: 'Categories Screen'),
            
            // Videos Tab (Index 2)
            const _DemoTabPlaceholder(title: 'Videos Screen'),
            
            // Products Tab (Index 3)
            const _DemoTabPlaceholder(title: 'Products Screen'),
            
            // Profile Tab (Index 4)
            const _DemoTabPlaceholder(title: 'Profile Screen'),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _currentTab,
        onTap: (index) {
          setState(() {
            _currentTab = index;
          });
        },
      ),
    );
  }

  Widget _buildHomeFeed() {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      color: AppColors.primary,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          AppSpacing.verticalSM,
          HomeHeader(
            onCartTap: () => Get.toNamed('/cart'),
            onNotificationTap: () => Get.snackbar(
              'Notifications',
              'You have no new notifications.',
              snackPosition: SnackPosition.BOTTOM,
            ),
            onLanguageTap: () => Get.snackbar(
              'Language Switcher',
              'Multilingual support is coming soon.',
              snackPosition: SnackPosition.BOTTOM,
            ),
          ),
          AppSpacing.verticalSM,
          SearchBarWidget(
            onChanged: (val) {
              if (val.isNotEmpty) {
                Get.toNamed('/product-list');
              }
            },
          ),
          AppSpacing.verticalSM,
          const PromoBannerSlider(),
          AppSpacing.verticalMD,
          const ServicesSection(),
          AppSpacing.verticalMD,
          const CategoriesSection(),
          AppSpacing.verticalMD,
          const NearbyVendorSection(),
          AppSpacing.verticalLG,
        ],
      ),
    );
  }
}

class _DemoTabPlaceholder extends StatelessWidget {
  final String title;

  const _DemoTabPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction_rounded,
            size: 64,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'This page is under construction.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
