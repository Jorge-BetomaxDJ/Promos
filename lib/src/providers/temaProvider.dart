// ignore_for_file: file_names

import 'package:flutter/material.dart';

import '../constants.dart';

class TemaProvider with ChangeNotifier {
  bool _isDark = false;
  Color colorBase = kColorWhite;
  Color textBase = kColorDarkBlue;

  bool get isDark {
    return _isDark;
  }

  set isDark(bool isDark) {
    _isDark = isDark;
    colorBase = isDark ? kColorDarkBlue : kColorWhite;
    textBase = isDark ? kColorWhite : kColorDarkBlue;
    notifyListeners();
  }
}
