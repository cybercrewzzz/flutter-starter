import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository.dart';
import 'package:ccz_flutter_starter/data/services/api_client.dart';
import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// Reads the checklist from your API (`GET /checklist`, `PATCH /checklist/{id}`).
///
/// Repositories own retries: reads are safe to repeat, so [fetchItems] tries a second time after a
/// network error or timeout. Writes are not retried.
class ChecklistRepositoryRemote implements ChecklistRepository {
  ChecklistRepositoryRemote({required ApiClient apiClient}) : _api = apiClient;

  final ApiClient _api;

  @override
  Future<Result<List<ChecklistItem>>> fetchItems() async {
    var result = await _api.getJson('/checklist');
    if (result case Error(error: NetworkError() || TimeoutError())) {
      result = await _api.getJson('/checklist');
    }
    switch (result) {
      case Ok(:final value):
        return _parse(value);
      case Error(:final error):
        return Result.error(error);
    }
  }

  @override
  Future<Result<void>> setDone(String id, {required bool done}) async {
    final result = await _api.patchJson('/checklist/$id', {'done': done});
    switch (result) {
      case Ok():
        return const Result.ok(null);
      case Error(:final error):
        return Result.error(error);
    }
  }

  Result<List<ChecklistItem>> _parse(Object? json) {
    if (json is! List<Object?>) return const Result.error(ParseError());
    final items = <ChecklistItem>[];
    for (final entry in json) {
      if (entry is! Map<String, Object?>) return const Result.error(ParseError());
      final id = entry['id'];
      final title = entry['title'];
      final detail = entry['detail'];
      if (id is! String || title is! String || detail is! String) return const Result.error(ParseError());
      items.add(ChecklistItem(id: id, title: title, detail: detail, done: entry['done'] == true));
    }
    return Result.ok(items);
  }
}
