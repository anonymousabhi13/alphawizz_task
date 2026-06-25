import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_spacing.dart';
import 'section_header.dart';
import 'service_item.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'OUR SERVICES',
        ),
        SizedBox(height: 4.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.md + 4.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Mobile Recharge
              ServiceItem(
                label: 'Mobile Recharge',
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.phone_android_rounded,
                      color: const Color(0xFF6B4EFF), // Vibrant purple
                      size: 34.r,
                    ),
                    Positioned(
                      right: 12.w,
                      top: 14.h,
                      child: Container(
                        padding: EdgeInsets.all(1.r),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFB000), // Amber bolt
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.flash_on_rounded,
                          color: Colors.white,
                          size: 10.r,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Fastag Recharge
              ServiceItem(
                label: 'Fastag Recharge',
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'FAST',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w900,
                        fontSize: 14.sp,
                        color: const Color(0xFFE28A18), // Orange
                        letterSpacing: -1,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: 1.h),
                      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F9D58), // Green tag bg
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                      child: Text(
                        'tag',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 9.sp,
                          color: Colors.white,
                          height: 1.0,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Gas Cylinder
              ServiceItem(
                label: 'Gas Cylinder',
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.propane_tank_rounded,
                      color: const Color(0xFFE84A4A), // Red cylinder
                      size: 34.r,
                    ),
                    Positioned(
                      bottom: 22.h,
                      child: Icon(
                        Icons.local_fire_department_rounded,
                        color: const Color(0xFFFFB000), // Flame
                        size: 14.r,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
