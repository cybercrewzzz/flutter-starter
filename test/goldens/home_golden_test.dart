@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/ui/checklist/view_models/checklist_view_model.dart';
import 'package:ccz_flutter_starter/ui/checklist/widgets/checklist_section.dart';
import 'package:ccz_flutter_starter/ui/home/widgets/home_screen.dart';

import '../../testing/fakes/fake_checklist_repository.dart';
import '../../testing/test_app.dart';

/// Golden images of the home screen in light and dark.
///
/// Generated and compared on Linux only (the CI operating system): goldens render differently on
/// other systems. Text shows as boxes until you bundle your font and load it in a
/// `flutter_test_config.dart`. Create or update them with the "Update goldens" workflow, or on Linux:
/// `flutter test --tags golden --update-goldens`.
void main() {
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('home screen (${mode.name})', (tester) async {
      tester.view.physicalSize = const Size(390 * 3, 844 * 3);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        TestApp(
          themeMode: mode,
          child: HomeScreen(
            sections: [ChecklistSection(viewModel: ChecklistViewModel(repository: FakeChecklistRepository()))],
          ),
        ),
      );
      await tester.pumpAndSettle();

      await expectLater(find.byType(HomeScreen), matchesGoldenFile('home_${mode.name}.png'));
    });
  }
}
