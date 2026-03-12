import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'divider_or_widget.dart';
import 'social_auth_button.dart';

class SocialAuthSection extends StatelessWidget {
  const SocialAuthSection({super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SocialAuthButton(
          label: 'Continue with Apple',
          iconPath: 'assets/icons/apple_logo.svg',
          onPressed: () {},
        ),
        SizedBox(height: 7.h),
        SocialAuthButton(
          label: 'Continue with Google',
          iconPath: 'assets/icons/google_logo.svg',
          onPressed: () {},
        ),
        SizedBox(height: 10.h),
        const DividerOrWidget(),
      ],
    );
  }
}
