import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';

class AuthTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final bool showVisibilityToggle;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode autovalidateMode;

  const AuthTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.showVisibilityToggle = false,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          obscureText: widget.obscureText && !_isPasswordVisible,
          keyboardType: widget.keyboardType,
          style: AppTextStyles.bold10,
          onChanged: widget.onChanged,
          validator: widget.validator,
          autovalidateMode: widget.autovalidateMode,
          decoration: InputDecoration(
            hintText: widget.hintText,
            errorStyle: const TextStyle(height: 0, fontSize: 0),
            suffixIcon: widget.showVisibilityToggle
                ? Padding(
                    padding: EdgeInsets.all(6.w).copyWith(bottom: 7.w),
                    child: IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.visibilityBg,
                      ),
                      color: AppColors.icon,
                      iconSize: 11.w,
                      isSelected: _isPasswordVisible,
                      selectedIcon: Icon(Icons.visibility_off_outlined),
                      icon: Icon(Icons.visibility_outlined),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  )
                : null,
            suffixIconConstraints: BoxConstraints(
              maxHeight: 38.w,
              maxWidth: 38.w,
            ),
          ),
        ),
      ],
    );
  }
}
