import 'dart:io';

import 'package:flutter/material.dart';
import '../../widgets/asset_image_widget.dart';

class PickedImageWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String path;
  const PickedImageWidget({
    super.key,
    required this.onTap,
    required this.path,
  });
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(24)),
      child: Stack(
        children: [
          Image.file(
            File(path),
            height: 200,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
          Positioned.fill(
            child: Container(
              color: Colors.grey
                  .withValues(alpha: 0.1), // Semi-transparent grey overlay
            ),
          ),
        ],
      ),
    );
  }
}
