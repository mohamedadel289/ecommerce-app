import 'package:ecommerce/core/constants/constants.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

@lazySingleton
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this.prefs) : super(_loadInitial(prefs));
  final SharedPreferences prefs;
  static ThemeMode _loadInitial(SharedPreferences prefs) {
    final savedTheme = prefs.getBool(CacheKeys.isDark) ?? false;
    ColorManager.isDark = savedTheme;
    return savedTheme ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> toggleTheme() async {
    final nextDark = !ColorManager.isDark;
    ColorManager.isDark = nextDark;
    await prefs.setBool(CacheKeys.isDark, nextDark);
    emit(nextDark ? ThemeMode.dark : ThemeMode.light);
  }
}
