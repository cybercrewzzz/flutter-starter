import 'package:ccz_flutter_starter/utils/app_error.dart';

/// One message per error type. A new `AppError` subtype will not compile until it has a message.
String errorMessage(Exception error) {
  if (error is! AppError) return 'Something went wrong. Try again.';
  return switch (error) {
    NetworkError() => 'You are offline. Check your connection and try again.',
    TimeoutError() => 'This is taking too long. Try again.',
    UnauthorizedError() => 'Please sign in again.',
    ClientError() => 'Something in the request was wrong.',
    ServerError() => 'Something went wrong on our side. Try again later.',
    ParseError() => 'We could not read the answer. Update the app and try again.',
  };
}
