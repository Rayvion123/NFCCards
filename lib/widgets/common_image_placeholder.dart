import 'dart:io';
import 'package:digital_business_card/widgets/image_view.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class CommonImagePlaceholder extends StatelessWidget {
  final dynamic image;
  final double size;
  final double borderRadius;
  final VoidCallback? onTap;

  const CommonImagePlaceholder({
    super.key,
    this.image,
    this.size = 100,
    this.borderRadius = 12,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: const Color(0xFFF2F4F7),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: image is File
                    ? Image.file(
                        image!,
                        fit: BoxFit.cover,
                        width: size,
                        height: size,
                      )
                    : ImageView(
                        path: image,
                        fit: BoxFit.cover,
                        width: size,
                        height: size,
                      ),
              )
            : Center(
                child: Text(
                  'no_photo'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ),
      ),
    );
  }
}
