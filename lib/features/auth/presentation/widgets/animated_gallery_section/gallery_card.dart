import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../models/gallery_image_item.dart';

class GalleryCard extends StatelessWidget {
  const GalleryCard({super.key, required this.item});

  final GalleryImageItem item;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(7.r),
      child: Image.asset(
        item.imagePath,
        width: item.width.w ,
        height: item.height.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
