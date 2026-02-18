import 'package:flutter/material.dart';
import 'package:observers_listenablebuilder/1_color_app/color_app.dart';


class ColorService extends ChangeNotifier {
  final Map<CardType, int> _colorCounter = {
    for (var color in CardType.values) color: 0,
  };

  void increment(CardType color) {
    _colorCounter[color] = _colorCounter[color]! + 1;
    notifyListeners();
  }

  int getCounter(CardType color) {
    return _colorCounter[color]!;
  }
}

final colorService = ColorService();
