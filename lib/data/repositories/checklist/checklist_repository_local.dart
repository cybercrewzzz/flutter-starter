import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository.dart';
import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// Sample data kept in memory, used while `AppConfig.apiBaseUrl` is empty.
class ChecklistRepositoryLocal implements ChecklistRepository {
  final Map<String, ChecklistItem> _items = {
    for (final item in _sample) item.id: item,
  };

  static const _sample = <ChecklistItem>[
    ChecklistItem(
      id: 'clean',
      title: 'Make it yours',
      detail: 'Run dart run tool/starter.dart clean to set your name and remove the starter branding.',
    ),
    ChecklistItem(
      id: 'platforms',
      title: 'Create the platform folders',
      detail: 'Run dart run tool/starter.dart platforms to add Android and iOS with the three flavours.',
    ),
    ChecklistItem(
      id: 'palette',
      title: 'Pick your palette',
      detail: 'Change the colours in lib/ui/core/themes/palettes. The contrast test tells you if a pair fails.',
    ),
    ChecklistItem(
      id: 'api',
      title: 'Connect your API',
      detail: 'Set apiBaseUrl per flavour in lib/config/app_config.dart (HTTPS outside dev).',
    ),
    ChecklistItem(
      id: 'ci',
      title: 'Turn on CI',
      detail: 'Push to GitHub: the workflow runs format, analyze and the tests on every pull request.',
    ),
  ];

  @override
  Future<Result<List<ChecklistItem>>> fetchItems() async => Result.ok(_items.values.toList());

  @override
  Future<Result<void>> setDone(String id, {required bool done}) async {
    final item = _items[id];
    if (item == null) return const Result.error(ClientError(404));
    _items[id] = item.copyWith(done: done);
    return const Result.ok(null);
  }
}
