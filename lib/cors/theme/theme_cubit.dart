import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const _themeKey = 'theme_mode';
  final GetStorage _storage = GetStorage();
  ThemeCubit() : super(ThemeMode.light) {
    _loadTheme();
  }

  bool get isDark => state == ThemeMode.dark;

  void _loadTheme() {
    final storedTheme = _storage.read<String>(_themeKey);
    if(storedTheme == 'dark') {
      emit(ThemeMode.dark);
    } else {
      emit(ThemeMode.light);
    }
  }

  void toggleTheme() {
    if(state == ThemeMode.light) {
      _storage.write(_themeKey, 'dark');
      emit(ThemeMode.dark);
    } else {
      _storage.write(_themeKey, 'light');
      emit(ThemeMode.light);
    }
  }

  void setLight() {
    _storage.write(_themeKey, 'light');
    emit(ThemeMode.light);
  }

  void setDark() {
    _storage.write(_themeKey, 'dark');
    emit(ThemeMode.dark);
  }
}
