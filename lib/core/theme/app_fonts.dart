import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class AppFonts {
  AppFonts._();

  /// Titles, scores and big numbers.
  static const String display = 'Lalezar';

  /// Everything else.
  static const String body = 'ReadexPro';

  /// Lists the font licenses on Flutter's license page, as the OFL requires.
  static void registerLicenses() {
    LicenseRegistry.addLicense(() async* {
      for (final font in ['Lalezar', 'ReadexPro']) {
        final text =
            await rootBundle.loadString('assets/fonts/$font-LICENSE.txt');
        yield LicenseEntryWithLineBreaks([font], text);
      }
    });
  }
}
