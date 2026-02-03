import 'package:flutter/material.dart';

class AssetImageWidget extends StatelessWidget {
  const AssetImageWidget({
    super.key,
    required this.name,
    this.scale = 1.0,
    this.fit,
    this.color,
    this.alignment = Alignment.center,
    this.height,
    this.width,
    this.onTap,
  });

  final String name;
  final double? scale;
  final BoxFit? fit;
  final Color? color;
  final AlignmentGeometry alignment;
  final double? height;
  final double? width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      child: Transform.scale(
        scale: scale,
        child: Image.asset(
          name,
          fit: fit,
          color: color,
          alignment: alignment,
          height: height,
          width: width,
        ),
      ),
    );
  }
}
