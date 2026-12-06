import 'package:flutter/material.dart';
import '../di/di.dart';
import '../widgets/colors.dart';
import 'theme_cubit.dart';

/// Sun/moon button in the same outlined-box style as the sidebar icons.
class ThemeToggleButton extends StatelessWidget {
  final bool small;
  const ThemeToggleButton({super.key, this.small = false});

  @override
  Widget build(BuildContext context) {
    final cubit = getIt<ThemeCubit>();
    final size = small ? 28.0 : 36.0;
    final radius = BorderRadius.circular(small ? 6 : 10);
    return Tooltip(
      message: cubit.isDark ? 'Light mode' : 'Dark mode',
      child: InkWell(
        borderRadius: radius,
        onTap: cubit.toggle,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: AppColors.textSecondary, width: 1),
          ),
          child: Icon(
            cubit.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            size: small ? 16 : 18,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
