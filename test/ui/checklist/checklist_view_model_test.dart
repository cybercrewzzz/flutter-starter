import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/ui/checklist/view_models/checklist_view_model.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';

import '../../../testing/fakes/fake_checklist_repository.dart';

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  test('loads the items when created', () async {
    final repository = FakeChecklistRepository();
    final viewModel = ChecklistViewModel(repository: repository);
    await _settle();

    expect(viewModel.items, sampleChecklist);
    expect(viewModel.doneCount, 1);
    expect(viewModel.load.completed, isTrue);
  });

  test('a failed load is an error the view can show', () async {
    final viewModel = ChecklistViewModel(repository: FakeChecklistRepository(fetchError: const NetworkError()));
    await _settle();

    expect(viewModel.load.error, isTrue);
    expect(viewModel.items, isEmpty);
  });

  test('toggle ticks at once and saves', () async {
    final repository = FakeChecklistRepository();
    final viewModel = ChecklistViewModel(repository: repository);
    await _settle();

    await viewModel.toggle.execute(viewModel.items.first);
    expect(viewModel.items.first.done, isTrue);
    expect(repository.items.first.done, isTrue);
  });

  test('toggle goes back when saving fails', () async {
    final repository = FakeChecklistRepository(setDoneError: const ServerError(500));
    final viewModel = ChecklistViewModel(repository: repository);
    await _settle();

    await viewModel.toggle.execute(viewModel.items.first);
    expect(viewModel.items.first.done, isFalse);
    expect(viewModel.toggle.error, isTrue);
  });
}
