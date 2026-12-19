import 'package:flutter/material.dart';

import '../servisler/sharedpreferencesservice.dart';

class TemaDurumu extends ChangeNotifier {
  final SharedPreferencesService _prefs;
  bool _karanlik;

  TemaDurumu({
    required SharedPreferencesService prefs,
    required bool baslangicKaranlik,
  })  : _prefs = prefs,
        _karanlik = baslangicKaranlik;

  bool get karanlikMi => _karanlik;
  ThemeMode get temaModu => _karanlik ? ThemeMode.dark : ThemeMode.light;

  Future<void> degistir() async {
    _karanlik = !_karanlik;
    notifyListeners();
    await _prefs.karanlikModKaydet(_karanlik);
  }
}
