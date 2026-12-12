import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/ui/checklist/view_models/checklist_view_model.dart';
import 'package:ccz_flutter_starter/ui/checklist/widgets/checklist_section.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';

import '../../../testing/fakes/fake_checklist_repository.dart';
import '../../../testing/test_app.dart';

Widget _screen(FakeChecklistRepository repository, {ThemeMode themeMode = ThemeMode.light}) => TestApp(
      themeMode: themeMode,
      child: Scaffold(
        body: ListView(children: [ChecklistSection(viewModel: ChecklistViewModel(repository: repository))]),
      ),
    );

void main() {
  testWidgets('shows the items and the progress', (tester) async {
    await tester.pumpWidget(_screen(FakeChecklistRepository()));
    await tester.pump();

    expect(find.text('First step'), findsOneWidget);
    expect(find.textContaining('1 of 2 done'), findsOneWidget);
  });

  testWidgets('ticking an item updates the progress', (tester) async {
    await tester.pumpWidget(_screen(FakeChecklistRepository()));
    await tester.pump();

    await tester.tap(find.text('First step'));
    await tester.pumpAndSettle();
    expect(find.textContaining('2 of 2 done'), findsOneWidget);
  });

  testWidgets('a failed save shows a message and unticks', (tester) async {
    await tester.pumpWidget(_screen(FakeChecklistRepository(setDoneError: const NetworkError())));
    await tester.pump();

    await tester.tap(find.text('First step'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.textContaining('1 of 2 done'), findsOneWidget);
  });

  testWidgets('a failed load shows the error and retries', (tester) async {
    final repository = FakeChecklistRepository(fetchError: const ServerError(503));
    await tester.pumpWidget(_screen(repository));
    await tester.pump();
    expect(find.textContaining('on our side'), findsOneWidget);

    repository.fetchError = null;
    await tester.tap(find.text('Try again'));
    await tester.pump();
    expect(find.text('First step'), findsOneWidget);
    expect(repository.fetchCalls, 2);
  });

  testWidgets('an empty list says so', (tester) async {
    await tester.pumpWidget(_screen(FakeChecklistRepository(items: const [])));
    await tester.pump();
    expect(find.text('Nothing to do yet.'), findsOneWidget);
  });

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('meets the accessibility guidelines (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      addTearDown(handle.dispose);
      await tester.pumpWidget(_screen(FakeChecklistRepository(), themeMode: mode));
      await tester.pump();

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}
