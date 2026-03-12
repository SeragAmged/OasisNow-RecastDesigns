import 'package:assessment_app/core/widgets/gradient_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_text_styles.dart';

class WelcomeTextSection extends StatelessWidget {
  const WelcomeTextSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GradientText(
          textWidget: Text(
            'Welcome to OasisNow',
            style: AppTextStyles.bold18,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'The best cooking and the best care from our professional hands to your plate',
          style: AppTextStyles.regular9,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
