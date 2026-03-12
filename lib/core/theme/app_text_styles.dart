import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const String fontFamily = 'Satoshi Variable';

  static TextStyle bold18 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.9,
    color: AppColors.primaryLight,
  );
  static TextStyle regular9 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 9.sp,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.09,
    color: AppColors.textSecondary,
  );
  static TextStyle bold10 = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textPrimary,
    fontSize: 10.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.10,
  );

  static TextStyle bold9 = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textHint,
    fontSize: 9.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.27,
  );
  static TextStyle bold12 = TextStyle(
    fontFamily: fontFamily,
    color: AppColors.textOnPrimary,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.36,
  );
}
