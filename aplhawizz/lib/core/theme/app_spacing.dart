import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSpacing {
  AppSpacing._();

  // Padding & Margin values
  static double get xs => 4.w;
  static double get sm => 8.w;
  static double get md => 16.w;
  static double get lg => 24.w;
  static double get xl => 32.w;

  // Vertical Spacing
  static Widget get verticalXS => SizedBox(height: 4.h);
  static Widget get verticalSM => SizedBox(height: 8.h);
  static Widget get verticalMD => SizedBox(height: 16.h);
  static Widget get verticalLG => SizedBox(height: 24.h);
  static Widget get verticalXL => SizedBox(height: 32.h);

  // Horizontal Spacing
  static Widget get horizontalXS => SizedBox(width: 4.w);
  static Widget get horizontalSM => SizedBox(width: 8.w);
  static Widget get horizontalMD => SizedBox(width: 16.w);
  static Widget get horizontalLG => SizedBox(width: 24.w);
  static Widget get horizontalXL => SizedBox(width: 32.w);

  // Border Radius values
  static double get radiusXS => 4.r;
  static double get radiusSM => 8.r;
  static double get radiusMD => 12.r;
  static double get radiusLG => 16.r;
  static double get radiusXL => 24.r;
  static double get radiusFull => 999.r;
}
