import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_spacing.dart';

class HomeHeader extends StatelessWidget {
  final String greeting;
  final String userName;
  final VoidCallback? onCartTap;
  final VoidCallback? onLanguageTap;
  final VoidCallback? onNotificationTap;

  const HomeHeader({
    super.key,
    this.greeting = 'Hello,',
    this.userName = 'Shreya Shah',
    this.onCartTap,
    this.onLanguageTap,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md + 4.w,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Greeting & Username
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  greeting,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary.withOpacity(0.8),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  userName,
                  style: AppTextStyles.headingLarge.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          
          // Action Icons Row
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Cart Icon
              IconButton(
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  size: 24.r,
                  color: AppColors.textPrimary.withOpacity(0.8),
                ),
                onPressed: onCartTap,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              SizedBox(width: 16.w),
              
              // Language Icon
              IconButton(
                icon: Icon(
                  Icons.translate_rounded,
                  size: 24.r,
                  color: AppColors.textPrimary.withOpacity(0.8),
                ),
                onPressed: onLanguageTap,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              SizedBox(width: 16.w),
              
              // Notification Icon
              IconButton(
                icon: Icon(
                  Icons.notifications_none_rounded,
                  size: 24.r,
                  color: AppColors.textPrimary.withOpacity(0.8),
                ),
                onPressed: onNotificationTap,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
