import 'package:flutter/material.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/colors.dart';

/// Sidebar contact row: 40×40 outlined icon box + label.
class RowInformationWidget extends StatelessWidget {
  final IconData? icon;
  final String? stringIcon;
  final String value;
  final VoidCallback? onTap;

  const RowInformationWidget({
    super.key,
    this.icon,
    this.stringIcon,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      mouseCursor: onTap == null
          ? SystemMouseCursors.basic
          : SystemMouseCursors.click,
      child: Row(
        children: [
          IconBox(icon: icon, stringIcon: stringIcon),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.base(size: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  final IconData? icon;
  final String? stringIcon;
  final bool small;

  const IconBox({super.key, this.icon, this.stringIcon, this.small = false});

  @override
  Widget build(BuildContext context) {
    final size = small ? 28.0 : 40.0;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(small ? 6 : 12),
        border: Border.all(color: AppColors.textSecondary, width: 1),
      ),
      child: stringIcon != null
          ? Text(stringIcon!, style: AppText.base(size: small ? 14 : 18))
          : Icon(icon, color: AppColors.textSecondary, size: small ? 16 : 20),
    );
  }
}
