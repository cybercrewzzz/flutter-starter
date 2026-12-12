/// Every error the data layer returns. The class is sealed, so a `switch` over it must handle
/// every case: Dart refuses to compile a switch that misses one.
sealed class AppError implements Exception {
  const AppError();
}

/// No connection, DNS failure, connection reset.
final class NetworkError extends AppError {
  const NetworkError();
}

/// The server did not answer in time.
final class TimeoutError extends AppError {
  const TimeoutError();
}

/// 401 or 403: the session is missing, expired or not allowed.
final class UnauthorizedError extends AppError {
  const UnauthorizedError();
}

/// Any other 4xx answer.
final class ClientError extends AppError {
  const ClientError(this.status);

  final int status;
}

/// A 5xx answer.
final class ServerError extends AppError {
  const ServerError(this.status);

  final int status;
}

/// The answer could not be read (not JSON, or not the expected shape).
final class ParseError extends AppError {
  const ParseError();
}
