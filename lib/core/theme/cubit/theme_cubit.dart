import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/app_constants.dart';
import '../../helpers/cache_helper.dart';

/// Holds the app's [ThemeMode] and remembers it between launches.
///
/// Follows the device setting until the user picks a theme.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._cacheHelper) : super(_savedMode(_cacheHelper));

  final CacheHelper _cacheHelper;

  static ThemeMode _savedMode(CacheHelper cacheHelper) {
    final saved = cacheHelper.getDataString(key: AppConstants.themeMode);
    return ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }

  bool get isDark => switch (state) {
        ThemeMode.dark => true,
        ThemeMode.light => false,
        ThemeMode.system =>
          WidgetsBinding.instance.platformDispatcher.platformBrightness ==
              Brightness.dark,
      };

  Future<void> toggleTheme() =>
      setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(mode);
    await _cacheHelper.saveData(key: AppConstants.themeMode, value: mode.name);
  }
}
