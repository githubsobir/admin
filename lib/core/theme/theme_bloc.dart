import 'dart:developer';

import 'package:admin/core/storage/local_db.dart';
import 'package:admin/core/theme/theme_code.dart';
import 'package:admin/core/theme/theme_mode.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
abstract class ThemeEvent {}

class ChangeThemeMode extends ThemeEvent {
  final AppThemeMode mode;
  ChangeThemeMode(this.mode);
}

class LoadSavedTheme extends ThemeEvent {}

class ResetTheme extends ThemeEvent {}

@lazySingleton
class ThemeBloc extends Bloc<ThemeEvent, AppThemeData> {
  final HiveBoxes _hiveBoxes = HiveBoxes();

  ThemeBloc()
      : super(AppThemeData(
    themeData: AppTheme.lightTheme(),
    mode: AppThemeMode.system,
  )) {
    on<ChangeThemeMode>(_onChangeThemeMode);
    on<LoadSavedTheme>(_onLoadSavedTheme);
    on<ResetTheme>(_onResetTheme);
  }

  Future<void> _onChangeThemeMode(
      ChangeThemeMode event,
      Emitter<AppThemeData> emit,
      ) async {
    try {
      final themeData = event.mode == AppThemeMode.dark
          ? AppTheme.darkTheme()
          : AppTheme.lightTheme();

      emit(state.copyWith(
        themeData: themeData,
        mode: event.mode,
      ));

      // Save to Hive
      _hiveBoxes.themeMode = event.mode.value;
      log('Theme mode changed to: ${event.mode.value}');
    } catch (e) {
      log('Error changing theme mode: $e');
    }
  }

  Future<void> _onLoadSavedTheme(
      LoadSavedTheme event,
      Emitter<AppThemeData> emit,
      ) async {
    try {
      // Load from Hive
      final modeString = _hiveBoxes.themeMode;
      final mode = AppThemeModeExtension.fromString(modeString);

      final themeData = mode == AppThemeMode.dark
          ? AppTheme.darkTheme()
          : AppTheme.lightTheme();

      emit(AppThemeData(
        themeData: themeData,
        mode: mode,
      ));

      log('Theme loaded from Hive: ${mode.value}');
    } catch (e) {
      log('Error loading saved theme: $e');
    }
  }

  Future<void> _onResetTheme(
      ResetTheme event,
      Emitter<AppThemeData> emit,
      ) async {
    try {
      _hiveBoxes.clearThemeData();

      emit(AppThemeData(
        themeData: AppTheme.lightTheme(),
        mode: AppThemeMode.system,
      ));

      log('Theme reset to default');
    } catch (e) {
      log('Error resetting theme: $e');
    }
  }
}
