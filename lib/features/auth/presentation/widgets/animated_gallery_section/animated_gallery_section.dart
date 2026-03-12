import 'package:assessment_app/features/auth/presentation/models/gallery_image_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'moving_image_row.dart';

class AnimatedGallerySection extends StatelessWidget {
  const AnimatedGallerySection({super.key});

  static final List<GalleryImageItem> _row1 = List.generate(
    7,
    (i) => GalleryImageItem(
      imagePath: 'assets/images/gallery/gallery_${i + 1}.png',
      width: 90,
      height: 121,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 7.h,
      children: [
        MovingImageRow(items: _row1),
        MovingImageRow(items: [..._row1]..shuffle(), reverse: true),
      ],
    );
  }
}
