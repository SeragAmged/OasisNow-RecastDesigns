import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class DividerOrWidget extends StatelessWidget {
  const DividerOrWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(color: AppColors.divider, thickness: 1.h),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text('or', style: AppTextStyles.bold9),
        ),
        Expanded(
          child: Divider(color: AppColors.divider, thickness: 1.h),
        ),
      ],
    );
  }
}
