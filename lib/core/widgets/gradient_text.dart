import 'package:assessment_app/core/theme/app_gradients.dart';
import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  const GradientText({super.key, required this.textWidget});
  final Widget textWidget;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          AppGradients.primaryGradient.createShader(bounds),
      child: textWidget,
    );
  }
}
