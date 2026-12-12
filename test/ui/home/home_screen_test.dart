import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/config/brand.dart';
import 'package:ccz_flutter_starter/ui/home/widgets/home_screen.dart';

import '../../../testing/test_app.dart';

void main() {
  testWidgets('shows the brand and a settings button with a label', (tester) async {
    await tester.pumpWidget(const TestApp(child: HomeScreen(sections: [])));

    expect(find.text(Brand.appName), findsWidgets);
    expect(find.byTooltip('Settings'), findsOneWidget);
  });

  testWidgets('without sections it says where to start', (tester) async {
    await tester.pumpWidget(const TestApp(child: HomeScreen(sections: [])));
    expect(find.textContaining('Start building'), findsOneWidget);
  });

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('meets the accessibility guidelines (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      addTearDown(handle.dispose);
      await tester.pumpWidget(TestApp(themeMode: mode, child: const HomeScreen(sections: [])));

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }

  testWidgets('layout survives the largest text size', (tester) async {
    tester.view.physicalSize = const Size(320 * 3, 640 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    // 200 %: WCAG 1.4.4. An overflow would fail the test.
    await tester.pumpWidget(
      TestApp(
        child: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(2)),
            child: const HomeScreen(sections: []),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
