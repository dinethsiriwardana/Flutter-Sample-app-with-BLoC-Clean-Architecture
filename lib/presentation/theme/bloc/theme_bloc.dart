import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../shared/theme/light_theme.dart';
import '../../../shared/theme/dark_theme.dart';

// Events
abstract class ThemeEvent {}

class ToggleTheme extends ThemeEvent {}

class SetLightTheme extends ThemeEvent {}

class SetDarkTheme extends ThemeEvent {}

// States
abstract class ThemeState {
  final ThemeData themeData;
  final bool isDark;

  const ThemeState(this.themeData, this.isDark);
}

class LightThemeState extends ThemeState {
  LightThemeState() : super(LightTheme.theme, false);
}

class DarkThemeState extends ThemeState {
  DarkThemeState() : super(DarkTheme.theme, true);
}

// Bloc
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(LightThemeState()) {
    on<ToggleTheme>(_onToggleTheme);
    on<SetLightTheme>(_onSetLightTheme);
    on<SetDarkTheme>(_onSetDarkTheme);
  }

  void _onToggleTheme(ToggleTheme event, Emitter<ThemeState> emit) {
    if (state is LightThemeState) {
      emit(DarkThemeState());
    } else {
      emit(LightThemeState());
    }
  }

  void _onSetLightTheme(SetLightTheme event, Emitter<ThemeState> emit) {
    emit(LightThemeState());
  }

  void _onSetDarkTheme(SetDarkTheme event, Emitter<ThemeState> emit) {
    emit(DarkThemeState());
  }
}
