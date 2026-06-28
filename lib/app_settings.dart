import 'package:flutter/material.dart';

class AppSettings {
  final ThemeMode themeMode;
  final double textScale;
  final String fontFamily;
  final bool highContrast;
  final Color? colorFilter;

  AppSettings({
    this.themeMode = ThemeMode.dark,
    this.textScale = 1.0,
    this.fontFamily = 'Roboto',
    this.highContrast = false,
    this.colorFilter,
  });

  AppSettings copyWith({
    ThemeMode? themeMode,
    double? textScale,
    String? fontFamily,
    bool? highContrast,
    Color? colorFilter,
    bool clearFilter = false,
  }) {
    return AppSettings(
      themeMode: themeMode ?? this.themeMode,
      textScale: textScale ?? this.textScale,
      fontFamily: fontFamily ?? this.fontFamily,
      highContrast: highContrast ?? this.highContrast,
      colorFilter: clearFilter ? null : (colorFilter ?? this.colorFilter),
    );
  }
}

final settingsNotifier = ValueNotifier<AppSettings>(AppSettings());
