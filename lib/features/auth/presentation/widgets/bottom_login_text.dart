import 'package:assessment_app/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';

class BottomLoginText extends StatelessWidget {
  const BottomLoginText({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      onPressed: () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Already have an account ', style: AppTextStyles.bold9),
          GradientText(
            textWidget: Text(
              'Login',
              style: AppTextStyles.bold9.copyWith(letterSpacing: 0.09),
            ),
          ),
        ],
      ),
    );
  }
}
