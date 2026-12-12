import 'package:flutter/foundation.dart';

import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository.dart';
import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/command.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// The example feature: a getting-started checklist.
///
/// State flows one way: repository → view model → view. User actions come back through commands.
class ChecklistViewModel extends ChangeNotifier {
  ChecklistViewModel({required ChecklistRepository repository}) : _repository = repository {
    load = Command0<List<ChecklistItem>>(_load)..execute();
    toggle = Command1<void, ChecklistItem>(_toggle);
  }

  final ChecklistRepository _repository;

  late final Command0<List<ChecklistItem>> load;
  late final Command1<void, ChecklistItem> toggle;

  List<ChecklistItem> _items = const [];

  List<ChecklistItem> get items => _items;

  int get doneCount => _items.where((i) => i.done).length;

  Future<Result<List<ChecklistItem>>> _load() async {
    final result = await _repository.fetchItems();
    if (result case Ok(:final value)) {
      _items = value;
      notifyListeners();
    }
    return result;
  }

  // Optimistic update: tick at once, untick if saving fails (the view shows a message).
  Future<Result<void>> _toggle(ChecklistItem item) async {
    final updated = item.copyWith(done: !item.done);
    _replace(updated);
    final result = await _repository.setDone(item.id, done: updated.done);
    if (result is Error<void>) _replace(item);
    return result;
  }

  void _replace(ChecklistItem item) {
    _items = [for (final i in _items) i.id == item.id ? item : i];
    notifyListeners();
  }

  @override
  void dispose() {
    load.dispose();
    toggle.dispose();
    super.dispose();
  }
}
