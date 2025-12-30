import 'package:flutter/material.dart';

enum AppThemeMode { light, dark, system }

extension AppThemeModeExtension on AppThemeMode {
  String get value {
    switch (this) {
      case AppThemeMode.light:
        return 'light';
      case AppThemeMode.dark:
        return 'dark';
      case AppThemeMode.system:
        return 'system';
    }
  }

  static AppThemeMode fromString(String value) {
    switch (value) {
      case 'light':
        return AppThemeMode.light;
      case 'dark':
        return AppThemeMode.dark;
      case 'system':
      default:
        return AppThemeMode.system;
    }
  }
}

class AppThemeData {
  final ThemeData themeData;
  final AppThemeMode mode;

  const AppThemeData({
    required this.themeData,
    required this.mode,
  });

  AppThemeData copyWith({
    ThemeData? themeData,
    AppThemeMode? mode,
  }) {
    return AppThemeData(
      themeData: themeData ?? this.themeData,
      mode: mode ?? this.mode,
    );
  }
}