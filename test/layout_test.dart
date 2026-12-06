import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:samy_portfolio/core/di/di.dart';
import 'package:samy_portfolio/main.dart';

void main() {
  setUp(() async {
    // Fresh singletons and asset cache per test (cached futures from a
    // previous test's zone never complete in the next one).
    await getIt.reset();
    setupDependencies();
    rootBundle.clear();
  });

  for (final size in const [
    Size(1440, 900),
    Size(1024, 768),
    Size(768, 1024),
    Size(390, 844),
  ]) {
    testWidgets('renders every tab without overflow at ${size.width}', (
      t,
    ) async {
      t.view.physicalSize = size;
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);

      // Spinners animate forever, so pump a bounded number of frames while
      // real async work (asset loading) completes.
      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await t.runAsync(
            () => Future.delayed(const Duration(milliseconds: 100)),
          );
          await t.pump(const Duration(milliseconds: 400));
        }
      }

      await t.pumpWidget(const PortfolioApp());
      await settle();

      for (final tab in ['About', 'Experience', 'Highlights']) {
        await t.tap(
          find.descendant(of: find.byType(TabBar), matching: find.text(tab)),
        );
        await settle();
        expect(
          find.byType(CircularProgressIndicator),
          findsNothing,
          reason: '$tab still loading @ ${size.width}',
        );
        expect(t.takeException(), isNull, reason: '$tab @ ${size.width}');
      }
      expect(find.text('Mohamed Samy'), findsWidgets);
    });
  }
}
