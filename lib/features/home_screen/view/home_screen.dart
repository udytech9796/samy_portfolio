import 'package:flutter/material.dart';
import '../../../core/config/app_config.dart';
import '../../../core/widgets/colors.dart';
import 'widgets/desktop_layout.dart';
import 'widgets/mobile_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(gradient: AppColors.background),
        child: LayoutBuilder(
          builder: (context, constraints) =>
              constraints.maxWidth < AppConfig.mobileBreakpoint
              ? const MobileLayout()
              : const DesktopLayout(),
        ),
      ),
    );
  }
}
