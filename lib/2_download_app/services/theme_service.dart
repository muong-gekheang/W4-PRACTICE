import 'package:flutter/material.dart';
import 'package:observers_listenablebuilder/2_download_app/ui/providers/theme_color_provider.dart';

class ThemeService extends ChangeNotifier {
  ThemeColor _currentTheme = ThemeColor.values[0];

  ThemeColor get currentTheme => _currentTheme;

  void selectNewTheme(ThemeColor theme) {
    _currentTheme = theme;
    notifyListeners();
  }
}

final themeService = ThemeService();
