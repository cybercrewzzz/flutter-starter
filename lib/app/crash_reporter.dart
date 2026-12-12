import 'package:flutter/foundation.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';

/// Where crash and error reports go. Plug in the crash-reporting service you choose by writing
/// one more implementation; the rest of the app only knows this interface.
///
/// Rules: every report carries the flavour and version; no personal data; `dev` and `uat` report to
/// a separate project from `prod`; declare the service in Play's Data safety form, Apple's privacy
/// details and the privacy manifest.
abstract class CrashReporter {
  void report(Object error, StackTrace? stack, {required bool fatal});
}

/// Prints to the debug console. The default until you choose a service.
class DebugCrashReporter implements CrashReporter {
  DebugCrashReporter(this.config);

  final AppConfig config;

  @override
  void report(Object error, StackTrace? stack, {required bool fatal}) {
    debugPrint('[${config.flavor.name}] ${fatal ? 'FATAL' : 'error'}: $error\n$stack');
  }
}
