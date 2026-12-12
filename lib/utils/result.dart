/// The result of an operation that can fail: [Ok] with a value, or [Error] with an exception.
///
/// The pattern from Flutter's architecture docs: Dart exceptions are unchecked, so callers forget
/// to catch them. A `Result` makes the failure part of the return type.
///
/// ```dart
/// switch (result) {
///   case Ok(:final value):
///     print(value);
///   case Error(:final error):
///     print(error);
/// }
/// ```
sealed class Result<T> {
  const Result();

  /// A successful result holding [value].
  const factory Result.ok(T value) = Ok<T>._;

  /// A failed result holding [error].
  const factory Result.error(Exception error) = Error<T>._;
}

/// A successful [Result].
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// A failed [Result].
final class Error<T> extends Result<T> {
  const Error._(this.error);

  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
