import 'package:flutter/material.dart';
import 'colors.dart';

/// Transparent card with a 2 px soft outline (blueprint §4.4).
BoxDecoration getBorderStyle(
  BuildContext context, {
  Color? containerColor,
  double radius = 20,
}) {
  return BoxDecoration(
    color: containerColor ?? AppColors.cardFill,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: AppColors.outline(context), width: 2),
  );
}

class DividerWidget extends StatelessWidget {
  final bool inset;
  const DividerWidget({super.key, this.inset = false});

  @override
  Widget build(BuildContext context) {
    final line = Container(
      color: AppColors.outline(context, .2),
      height: 2,
      width: double.infinity,
    );
    if (!inset) return line;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 20),
      child: line,
    );
  }
}
