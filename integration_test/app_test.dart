import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:ccz_flutter_starter/app/bootstrap.dart';
import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/config/brand.dart';

/// The critical journey on a real device: start, use the main feature, open settings.
/// `flutter test integration_test --flavor dev`
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('start, use the main feature, open settings', (tester) async {
    // bootstrap() installs the app's error hooks; give the test framework its own back.
    final testOnError = FlutterError.onError;
    final testPlatformOnError = tester.binding.platformDispatcher.onError;
    await bootstrap(const AppConfig.dev());
    FlutterError.onError = testOnError;
    tester.binding.platformDispatcher.onError = testPlatformOnError;
    await tester.pumpAndSettle();

    expect(find.text(Brand.appName), findsWidgets);

    // starter:example-start
    expect(find.textContaining('Getting started'), findsOneWidget);
    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.byWidgetPredicate((w) => w is Checkbox && w.value == true), findsWidgets);
    // starter:example-end

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
  });
}
