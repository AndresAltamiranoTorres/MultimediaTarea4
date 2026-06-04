import 'package:flutter/material.dart';

class UiProvider extends ChangeNotifier {
  int _selectedMenuOpt = 0;

  // Getter para obtener el valor
  int get selectedMenuOpt {
    return _selectedMenuOpt;
  }

  // Setter para cambiar el valor
  set selectedMenuOpt(int i) {
    _selectedMenuOpt = i;
    notifyListeners();
  }
}