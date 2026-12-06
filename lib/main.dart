import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/di/di.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/colors.dart';
import 'features/home_screen/view/home_screen.dart';
import 'l10n/app_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  static ThemeData _theme(AppPalette p) => ThemeData(
    useMaterial3: true,
    brightness: p.brightness,
    scaffoldBackgroundColor: p.background1,
    colorScheme: ColorScheme.fromSeed(
      seedColor: p.accent,
      brightness: p.brightness,
    ).copyWith(primary: p.accent, onPrimary: p.onAccent),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: p.textColor,
        borderRadius: BorderRadius.circular(6),
      ),
      textStyle: TextStyle(color: p.background1, fontSize: 12),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: p.accent,
      selectionColor: p.accent.withValues(alpha: .3),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, Brightness>(
      bloc: getIt<ThemeCubit>(),
      builder: (context, brightness) {
        final palette = AppPalette.of(brightness);
        AppColors.current = palette;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Mohamed Samy — Human Resources Officer',
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: _theme(palette),
          // Keyed so every widget repaints with the new palette; the selected
          // tab survives because it lives in HomeCubit.
          home: HomeScreen(key: ValueKey(brightness)),
        );
      },
    );
  }
}
