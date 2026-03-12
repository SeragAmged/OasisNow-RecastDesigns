import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'auth_text_field.dart';
import '../../cubit/auth_cubit.dart';

class SignUpFormSection extends StatelessWidget {
  const SignUpFormSection({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 6.h,
        children: [
          AuthTextField(
            hintText: 'Email',
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            validator: context.read<AuthCubit>().validateEmail,
            onChanged: (value) =>
                context.read<AuthCubit>().validateEmail(value),
          ),
          AuthTextField(
            hintText: 'Password',
            controller: passwordController,
            obscureText: true,
            showVisibilityToggle: true,
            validator: context.read<AuthCubit>().validatePassword,
            onChanged: (value) =>
                context.read<AuthCubit>().validatePassword(value),
          ),
          AuthTextField(
            hintText: 'Re-enter Password',
            controller: confirmPasswordController,
            obscureText: true,
            showVisibilityToggle: true,
            validator: (value) => context
                .read<AuthCubit>()
                .validateConfirmPassword(passwordController.text, value),
            onChanged: (value) {
              context.read<AuthCubit>().validateConfirmPassword(
                passwordController.text,
                value,
              );
            },
          ),
        ],
      ),
    );
  }
}
