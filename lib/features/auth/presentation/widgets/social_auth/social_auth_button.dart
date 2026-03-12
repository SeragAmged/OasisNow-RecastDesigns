import 'package:assessment_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/theme/app_button_styles.dart';

class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    super.key,
    required this.label,
    required this.iconPath,
    this.onPressed,
  });

  final String label;
  final String iconPath;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: AppButtonStyles.blackBordered,
      child: Row(
        children: [
          SvgPicture.asset(iconPath, width: 15.w),
          Spacer(),
          Text(label, style: AppTextStyles.bold10),
          Spacer(),
        ],
      ),
    );
  }
}
