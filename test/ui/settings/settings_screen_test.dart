import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/ui/core/view_models/app_view_model.dart';
import 'package:ccz_flutter_starter/ui/settings/widgets/settings_screen.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';

import '../../../testing/fakes/fake_settings_repository.dart';
import '../../../testing/test_app.dart';

void main() {
  testWidgets('choosing Dark saves the theme mode', (tester) async {
    final repository = FakeSettingsRepository();
    final viewModel = AppViewModel(settingsRepository: repository);
    await tester.pumpWidget(TestApp(child: SettingsScreen(viewModel: viewModel, config: const AppConfig.dev())));

    await tester.tap(find.text('Dark'));
    await tester.pump();

    expect(viewModel.themeMode, ThemeMode.dark);
    expect(repository.themeMode, ThemeMode.dark);
  });

  testWidgets('a failed save goes back to the previous mode', (tester) async {
    final repository = FakeSettingsRepository(saveError: const NetworkError());
    final viewModel = AppViewModel(settingsRepository: repository);
    await tester.pumpWidget(TestApp(child: SettingsScreen(viewModel: viewModel, config: const AppConfig.dev())));

    await tester.tap(find.text('Dark'));
    await tester.pump();

    expect(viewModel.themeMode, ThemeMode.system);
  });

  testWidgets('shows which flavour is running', (tester) async {
    final viewModel = AppViewModel(settingsRepository: FakeSettingsRepository());
    await tester.pumpWidget(TestApp(child: SettingsScreen(viewModel: viewModel, config: const AppConfig.uat())));
    expect(find.textContaining('Flavour: uat'), findsOneWidget);
  });

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('meets the accessibility guidelines (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      addTearDown(handle.dispose);
      final viewModel = AppViewModel(settingsRepository: FakeSettingsRepository());
      await tester.pumpWidget(
        TestApp(themeMode: mode, child: SettingsScreen(viewModel: viewModel, config: const AppConfig.dev())),
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}
