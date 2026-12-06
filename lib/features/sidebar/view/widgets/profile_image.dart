import 'package:flutter/material.dart';
import '../../../../core/helpers/methods.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';

/// Profile photo; falls back to the owner's initials if the image is missing.
class ProfileImage extends StatelessWidget {
  final String path;
  final String name;
  final double size;
  final double radius;

  const ProfileImage({
    super.key,
    required this.path,
    required this.name,
    required this.size,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: AppColors.accent,
      child: Text(
        initialsOf(name),
        style: AppText.base(
          size: size * .32,
          weight: FontWeight.w600,
          color: AppColors.onAccent,
        ),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: path.isEmpty
          ? fallback
          : Image.asset(
              path,
              width: size,
              height: size,
              fit: BoxFit.cover,
              semanticLabel: name,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}
