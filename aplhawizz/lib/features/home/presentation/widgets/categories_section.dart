import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../controllers/home_controller.dart';
import '../../../../controllers/product_controller.dart';
import 'category_item.dart';
import 'section_header.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  IconData _getCategoryIcon(String slug) {
    switch (slug.toLowerCase()) {
      case 'electronics':
        return Icons.phone_iphone_rounded;
      case 'fashion':
        return Icons.business_center_rounded;
      case 'furniture':
        return Icons.weekend_rounded;
      case 'groceries':
        return Icons.local_grocery_store_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }

  Color _getCategoryColor(String slug) {
    switch (slug.toLowerCase()) {
      case 'electronics':
        return const Color(0xFF333333);
      case 'fashion':
        return const Color(0xFFC68B59);
      case 'furniture':
        return const Color(0xFF5A9FFE);
      case 'groceries':
        return const Color(0xFF0F9D58);
      default:
        return const Color(0xFF6366F1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.find<HomeController>();
    final ProductController productController = Get.find<ProductController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'CATEGORIES',
          actionText: 'VIEW ALL',
          onActionTap: () {
            productController.setCategory(null);
            Get.toNamed('/product-list');
          },
        ),
        SizedBox(height: 4.h),
        SizedBox(
          height: 74.h,
          child: Obx(() {
            if (homeController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            final list = homeController.categories;
            if (list.isEmpty) {
              return const Center(
                child: Text(
                  'No categories',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md + 4.w),
              itemCount: list.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final cat = list[index];
                return CategoryItem(
                  label: cat.name,
                  iconWidget: Icon(
                    _getCategoryIcon(cat.slug),
                    color: _getCategoryColor(cat.slug),
                    size: 22.r,
                  ),
                  onTap: () {
                    productController.setCategory(cat.id);
                    Get.toNamed('/product-list');
                  },
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
