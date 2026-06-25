import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../controllers/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController(text: "test@example.com");
  final _passwordController = TextEditingController(text: "password123");
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 20.h),

                // Brand Logo with Golden/Orange Ring
                Center(
                  child: Container(
                    padding: EdgeInsets.all(18.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.8),
                        width: 2.w,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.08),
                          blurRadius: 16.r,
                          offset: Offset(0, 8.h),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 44.r,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                SizedBox(height: 28.h),

                // Titles
                Text(
                  "Welcome Back",
                  style: AppTextStyles.headingLarge.copyWith(
                    fontSize: 26.sp,
                    color: AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 6.h),
                Text(
                  "Log in to your premium account",
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 36.h),

                // Form Fields
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Email Field
                      _buildTextField(
                        controller: _emailController,
                        hintText: "Email Address",
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter email";
                          }
                          if (!GetUtils.isEmail(value.trim())) {
                            return "Please enter a valid email address";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 16.h),

                      // Password Field
                      _buildTextField(
                        controller: _passwordController,
                        hintText: "Password",
                        prefixIcon: Icons.lock_outline_rounded,
                        isPassword: true,
                        obscureText: _obscurePassword,
                        onSuffixTap: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter password";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 32.h),

                      // Login Button
                      Obx(
                        () => _buildLoginButton(
                          isLoading: authController.isLoading.value,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              authController.login(
                                _emailController.text.trim(),
                                _passwordController.text,
                              );
                            }
                          },
                        ),
                      ),
                      SizedBox(height: 24.h),

                      // Demo Credentials Box
                      // Container(
                      //   padding: EdgeInsets.all(12.r),
                      //   decoration: BoxDecoration(
                      //     color: AppColors.primary.withOpacity(0.04),
                      //     borderRadius: BorderRadius.circular(12.r),
                      //     border: Border.all(
                      //       color: AppColors.primary.withOpacity(0.12),
                      //       width: 1.w,
                      //     ),
                      //   ),
                      //   // child: Row(
                      //   //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   //   children: [
                      //   //     Icon(
                      //   //       Icons.info_outline_rounded,
                      //   //       color: AppColors.primary,
                      //   //       size: 18.r,
                      //   //     ),
                      //   //     // SizedBox(width: 10.w),
                      //   //     // Expanded(
                      //   //     //   child: Column(
                      //   //     //     crossAxisAlignment: CrossAxisAlignment.start,
                      //   //     //     children: [
                      //   //     //       Text(
                      //   //     //         "Demo Credentials",
                      //   //     //         style: AppTextStyles.labelMedium.copyWith(
                      //   //     //           fontWeight: FontWeight.bold,
                      //   //     //           color: AppColors.textPrimary,
                      //   //     //           fontSize: 12.sp,
                      //   //     //         ),
                      //   //     //       ),
                      //   //     //       SizedBox(height: 3.h),
                      //   //     //       Text(
                      //   //     //         "Email: test@example.com\nPassword: password123",
                      //   //     //         style: TextStyle(
                      //   //     //           fontSize: 11.sp,
                      //   //     //           color: AppColors.textSecondary,
                      //   //     //           height: 1.35,
                      //   //     //         ),
                      //   //     //       ),
                      //   //     //     ],
                      //   //     //   ),
                      //   //     // ),
                      //   //   ],
                      //   // ),
                      // ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onSuffixTap,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.015),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textMuted.withOpacity(0.8),
            fontSize: 13.sp,
          ),
          prefixIcon: Icon(
            prefixIcon,
            color: AppColors.textMuted.withOpacity(0.8),
            size: 20.r,
          ),
          suffixIcon: isPassword
              ? GestureDetector(
                  onTap: onSuffixTap,
                  child: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.textMuted,
                    size: 20.r,
                  ),
                )
              : null,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide(
              color: AppColors.border.withOpacity(0.5),
              width: 1.w,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide(
              color: AppColors.border.withOpacity(0.5),
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide(color: AppColors.primary, width: 1.2.w),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide(color: AppColors.error, width: 1.w),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14.r),
            borderSide: BorderSide(color: AppColors.error, width: 1.2.w),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton({
    required bool isLoading,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        gradient: AppColors.orangeGradient,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.18),
            blurRadius: 12.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 20.r,
                width: 20.r,
                child: const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                "Log In",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
