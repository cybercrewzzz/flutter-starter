import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository_remote.dart';
import 'package:ccz_flutter_starter/data/services/api_client.dart';
import 'package:ccz_flutter_starter/domain/models/checklist_item.dart';
import 'package:ccz_flutter_starter/utils/app_error.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

ChecklistRepositoryRemote _repository(MockClient mock) => ChecklistRepositoryRemote(
      apiClient: ApiClient(baseUrl: 'https://api.example.com', flavor: Flavor.prod, client: mock),
    );

const _body = '[{"id":"a","title":"First","detail":"One","done":true},{"id":"b","title":"Second","detail":"Two"}]';

void main() {
  test('parses the list', () async {
    final repository = _repository(MockClient((_) async => http.Response(_body, 200)));
    final result = await repository.fetchItems();
    expect((result as Ok<List<ChecklistItem>>).value, const [
      ChecklistItem(id: 'a', title: 'First', detail: 'One', done: true),
      ChecklistItem(id: 'b', title: 'Second', detail: 'Two'),
    ]);
  });

  test('retries a read once after a network error', () async {
    var calls = 0;
    final repository = _repository(MockClient((_) async {
      calls++;
      if (calls == 1) throw http.ClientException('offline');
      return http.Response(_body, 200);
    }));
    final result = await repository.fetchItems();
    expect(result, isA<Ok<List<ChecklistItem>>>());
    expect(calls, 2);
  });

  test('does not retry a write', () async {
    var calls = 0;
    final repository = _repository(MockClient((_) async {
      calls++;
      throw http.ClientException('offline');
    }));
    final result = await repository.setDone('a', done: true);
    expect(result, isA<Error<void>>());
    expect(calls, 1);
  });

  test('a wrong shape is a ParseError', () async {
    final repository = _repository(MockClient((_) async => http.Response('[{"id":1}]', 200)));
    final result = await repository.fetchItems();
    expect((result as Error<List<ChecklistItem>>).error, isA<ParseError>());
  });
}
