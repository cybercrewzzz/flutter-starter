import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository.dart';
import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

const sampleChecklist = <ChecklistItem>[
  ChecklistItem(id: 'a', title: 'First step', detail: 'Do the first thing.'),
  ChecklistItem(id: 'b', title: 'Second step', detail: 'Do the second thing.', done: true),
];

/// In-memory checklist for tests. Set [fetchError] or [setDoneError] to make a call fail.
class FakeChecklistRepository implements ChecklistRepository {
  FakeChecklistRepository({List<ChecklistItem> items = sampleChecklist, this.fetchError, this.setDoneError})
      : items = List.of(items);

  List<ChecklistItem> items;
  Exception? fetchError;
  Exception? setDoneError;
  int fetchCalls = 0;

  @override
  Future<Result<List<ChecklistItem>>> fetchItems() async {
    fetchCalls++;
    final error = fetchError;
    if (error != null) return Result.error(error);
    return Result.ok(List.of(items));
  }

  @override
  Future<Result<void>> setDone(String id, {required bool done}) async {
    final error = setDoneError;
    if (error != null) return Result.error(error);
    items = [for (final i in items) i.id == id ? i.copyWith(done: done) : i];
    return const Result.ok(null);
  }
}
