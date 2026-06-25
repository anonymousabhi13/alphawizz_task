import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_spacing.dart';
import 'section_header.dart';
import 'vendor_card.dart';

class NearbyVendorSection extends StatelessWidget {
  const NearbyVendorSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'NEARBY VENDOR',
          actionText: 'VIEW ALL',
          onActionTap: () => Get.toNamed('/product-list'),
        ),
        RepaintBoundary(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.md + 4.w),
            child: VendorCard(
              name: 'Velvet & Oak',
              imageUrl: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?q=80&w=600&auto=format&fit=crop', // Elegant storefront look
              discount: '20% Off',
              rating: 4.8,
              location: 'Austin, TX',
              description: 'Handmade wooden pieces inspired by the beauty of the Pacific Northwest.',
              onTap: () {},
            ),
          ),
        ),
      ],
    );
  }
}
