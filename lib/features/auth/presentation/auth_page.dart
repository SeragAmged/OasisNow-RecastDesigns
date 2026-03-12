import 'package:assessment_app/features/auth/presentation/widgets/sign_up/sign_up_animated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'cubit/auth_cubit.dart';
import 'cubit/auth_state.dart';
import 'widgets/animated_gallery_section/animated_gallery_section.dart';
import 'widgets/bottom_login_text.dart';
import 'widgets/sign_up/sign_up_form_section.dart';
import 'widgets/social_auth/social_auth_section.dart';
import 'widgets/welcome_text_section.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            final cubit = context.read<AuthCubit>();

            String? errorMessage;
            if (state.emailError != null) {
              errorMessage = state.emailError;
            } else if (state.passwordError != null) {
              errorMessage = state.passwordError;
            } else if (state.confirmPasswordError != null) {
              errorMessage = state.confirmPasswordError;
            }

            return PopScope(
              canPop: state.screenMode != AuthScreenMode.signUp,
              onPopInvokedWithResult: (didPop, result) {
                if (!didPop) cubit.switchToWelcome();
                _formKey.currentState?.reset();
              },
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 3.h),

                    const AnimatedGallerySection(),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.0.w),
                      child: Column(
                        children: [
                          SizedBox(height: 16.h),
                          const WelcomeTextSection(),
                          SizedBox(height: 29.h),
                          AnimatedCrossFade(
                            duration: const Duration(milliseconds: 300),
                            firstChild: SocialAuthSection(),
                            secondChild: SignUpFormSection(
                              formKey: _formKey,
                              emailController: _emailController,
                              passwordController: _passwordController,
                              confirmPasswordController:
                                  _confirmPasswordController,
                            ),
                            crossFadeState:
                                state.screenMode == AuthScreenMode.welcome
                                ? CrossFadeState.showFirst
                                : CrossFadeState.showSecond,
                          ),
                          SizedBox(height: 9.h),
                          SignUpAnimatedButton(
                            state: state,
                            onPressed: () {
                              if (state.screenMode == AuthScreenMode.welcome) {
                                cubit.switchToSignUp();
                              } else {
                                if (_formKey.currentState?.validate() ??
                                    false) {
                                  cubit.signUp(
                                    _emailController.text,
                                    _passwordController.text,
                                  );
                                }
                              }
                            },
                          ),

                          SizedBox(height: 6.h),

                          AnimatedCrossFade(
                            duration: const Duration(milliseconds: 300),
                            firstChild: const BottomLoginText(),
                            secondChild: errorMessage != null
                                ? Text(
                                    errorMessage,
                                    style: AppTextStyles.bold9.copyWith(
                                      color: AppColors.error,
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            crossFadeState:
                                state.screenMode == AuthScreenMode.welcome
                                ? CrossFadeState.showFirst
                                : CrossFadeState.showSecond,
                          ),

                          SizedBox(height: 16.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
