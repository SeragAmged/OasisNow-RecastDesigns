import 'package:assessment_app/core/theme/app_colors.dart';
import 'package:assessment_app/core/theme/app_text_styles.dart';
import 'package:assessment_app/core/widgets/gradient_elevated_button.dart';
import 'package:assessment_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpAnimatedButton extends StatelessWidget {
  const SignUpAnimatedButton({
    super.key,
    required this.state,
    required this.onPressed,
  });

  final AuthState state;
  final VoidCallback onPressed;

  bool get _isSignUp => state.screenMode == AuthScreenMode.signUp;

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: GradientElevatedButton(
        onPressed: onPressed,
        gradient: null,
        border: Border.all(),
        color: AppColors.buttonSecondary,
        child: Text('Continue with OasisNow', style: AppTextStyles.bold10),
      ),
      secondChild: GradientElevatedButton(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 13.h),
        onPressed: onPressed,
        child: state.isLoading
            ? const CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(AppColors.onPrimary),
              )
            : Text('Sign Up', style: AppTextStyles.bold12),
      ),
      crossFadeState: _isSignUp
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 300),
    );
  }
}
