import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// The example feature's data. Abstract: the app picks the local or remote version at start-up,
/// and tests use a fake.
abstract class ChecklistRepository {
  Future<Result<List<ChecklistItem>>> fetchItems();

  Future<Result<void>> setDone(String id, {required bool done});
}
