import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';

class GradientElevatedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Gradient? gradient;
  final Color? color;
  final double? borderRadius;
  final EdgeInsets? padding;
  final BoxBorder? border;

  const GradientElevatedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.gradient = AppGradients.primaryGradient,
    this.borderRadius,
    this.padding,
    this.color,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: gradient,
        color: color,
        border:
            border ?? Border.all(color: AppColors.ctaActiveBorder, width: 1.w),
        borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(borderRadius ?? 16.r),
          child: Padding(
            padding:
                padding ??
                EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [child],
            ),
          ),
        ),
      ),
    );
  }
}
