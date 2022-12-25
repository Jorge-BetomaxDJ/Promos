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
    this._isDark = isDark;
    this.colorBase = isDark ? kColorDarkBlue : kColorWhite;
    this.textBase = isDark ? kColorWhite : kColorDarkBlue;
    notifyListeners();
  }
}
