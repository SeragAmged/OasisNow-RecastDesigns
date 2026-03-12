import 'package:flutter/material.dart';
import 'package:assessment_app/core/theme/app_text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

abstract final class AppButtonStyles {
  static ButtonStyle blackBordered = ElevatedButton.styleFrom(
    backgroundColor: AppColors.background,
    foregroundColor: AppColors.textPrimary,
    textStyle: AppTextStyles.bold10,
    side: BorderSide(color: AppColors.socialButtonBorder, width: 1.5.w),
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
  );
  static ButtonStyle greyBorderless = ElevatedButton.styleFrom(
    backgroundColor: AppColors.buttonSecondary,
    side: BorderSide.none,
    foregroundColor: AppColors.textPrimary,
    textStyle: AppTextStyles.bold10,
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
  );
}
