import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country/core/theme/theme_preferences.dart';

enum CustomThemeMode { light, dark, system }

class ThemeCubit extends Cubit<CustomThemeMode> {
  final ThemePreferences themePreferences;

  ThemeCubit({required this.themePreferences}) : super(CustomThemeMode.system) {
    _loadTheme();
  }

  void _loadTheme() async {
    final savedTheme = await themePreferences.getTheme();
    emit(_stringToThemeMode(savedTheme));
  }

  void setTheme(CustomThemeMode mode) async {
    emit(mode);
    await themePreferences.setTheme(_themeModeToString(mode));
  }

  CustomThemeMode _stringToThemeMode(String theme) {
    switch (theme) {
      case 'light':
        return CustomThemeMode.light;
      case 'dark':
        return CustomThemeMode.dark;
      case 'system':
      default:
        return CustomThemeMode.system;
    }
  }

  String _themeModeToString(CustomThemeMode mode) {
    switch (mode) {
      case CustomThemeMode.light:
        return 'light';
      case CustomThemeMode.dark:
        return 'dark';
      case CustomThemeMode.system:
        return 'system';
    }
  }

  ThemeMode get themeMode {
    switch (state) {
      case CustomThemeMode.light:
        return ThemeMode.light;
      case CustomThemeMode.dark:
        return ThemeMode.dark;
      case CustomThemeMode.system:
        return ThemeMode.system;
    }
  }
}
