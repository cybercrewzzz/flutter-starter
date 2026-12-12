import 'package:flutter/foundation.dart';

import 'package:ccz_flutter_starter/utils/result.dart';

/// Wraps one user action: tracks running, error and completed, and ignores a second call while
/// the first one runs (a double-tapped button can't send two requests).
abstract class Command<T> extends ChangeNotifier {
  bool _running = false;
  Result<T>? _result;

  bool get running => _running;

  /// The last result, or null before the first run and after [clearResult].
  Result<T>? get result => _result;

  bool get error => _result is Error<T>;

  bool get completed => _result is Ok<T>;

  void clearResult() {
    _result = null;
    notifyListeners();
  }

  Future<void> _run(Future<Result<T>> Function() action) async {
    if (_running) return;
    _running = true;
    _result = null;
    notifyListeners();
    try {
      _result = await action();
    } on Exception catch (e) {
      // Anything the data layer did not turn into a Result still ends up as an error state.
      _result = Result.error(e);
    } finally {
      _running = false;
      notifyListeners();
    }
  }
}

/// A [Command] without an argument.
class Command0<T> extends Command<T> {
  Command0(this._action);

  final Future<Result<T>> Function() _action;

  Future<void> execute() => _run(_action);
}

/// A [Command] with one argument.
class Command1<T, A> extends Command<T> {
  Command1(this._action);

  final Future<Result<T>> Function(A argument) _action;

  Future<void> execute(A argument) => _run(() => _action(argument));
}
