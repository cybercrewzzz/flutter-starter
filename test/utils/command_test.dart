import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/utils/command.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

void main() {
  test('tracks running, then completed with the result', () async {
    final command = Command0<int>(() async => const Result.ok(42));
    expect(command.running, isFalse);

    final run = command.execute();
    expect(command.running, isTrue);
    await run;

    expect(command.running, isFalse);
    expect(command.completed, isTrue);
    expect((command.result! as Ok<int>).value, 42);
  });

  test('ignores a second call while the first one runs', () async {
    final gate = Completer<Result<int>>();
    var calls = 0;
    final command = Command0<int>(() {
      calls++;
      return gate.future;
    });

    final first = command.execute();
    await command.execute();
    expect(calls, 1);

    gate.complete(const Result.ok(1));
    await first;
    expect(command.completed, isTrue);
  });

  test('reports an error and clears it', () async {
    final command = Command1<void, String>((_) async => Result.error(Exception('failed')));
    await command.execute('x');
    expect(command.error, isTrue);

    command.clearResult();
    expect(command.result, isNull);
  });
}
