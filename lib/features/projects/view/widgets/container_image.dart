import 'package:flutter/material.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';

/// Cover image with a gradient + initials fallback when the asset is missing.
class ContainerImage extends StatelessWidget {
  final String imageUrl;
  final String fallbackText;
  final IconData? fallbackIcon;
  final double height;
  final BorderRadius borderRadius;

  const ContainerImage({
    super.key,
    required this.imageUrl,
    required this.fallbackText,
    this.fallbackIcon,
    required this.height,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.cover1, AppColors.cover2],
        ),
      ),
      child: fallbackIcon != null
          ? Icon(fallbackIcon, size: 52, color: AppColors.coverIcon)
          : Text(
              initialsOf(fallbackText),
              style: AppText.base(
                size: 48,
                weight: FontWeight.w600,
                color: AppColors.coverIcon,
              ),
            ),
    );
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: imageUrl.isEmpty
            ? fallback
            : Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                semanticLabel: fallbackText,
                errorBuilder: (_, _, _) => fallback,
              ),
      ),
    );
  }
}
