import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static const _kTema = 'tema_karanlik';
  static const _kButce = 'aylik_butce';
  static const _kAltin = 'altin';
  static const _kSonKazanilan = 'son_kazanilan_altin';
  static const _kSahipOlunan = 'sahip_olunan_urunler';
  static const _kZirh = 'kusanilan_zirh';
  static const _kKilic = 'kusanilan_kilic';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<bool> karanlikModMu() async => (await _prefs).getBool(_kTema) ?? false;
  Future<void> karanlikModKaydet(bool deger) async =>
      (await _prefs).setBool(_kTema, deger);

  Future<double> butceGetir() async =>
      (await _prefs).getDouble(_kButce) ?? 3000.0;
  Future<void> butceKaydet(double deger) async =>
      (await _prefs).setDouble(_kButce, deger);

  Future<int> altinGetir() async => (await _prefs).getInt(_kAltin) ?? 0;
  Future<void> altinKaydet(int deger) async =>
      (await _prefs).setInt(_kAltin, deger);

  Future<int> sonKazanilanGetir() async =>
      (await _prefs).getInt(_kSonKazanilan) ?? 0;
  Future<void> sonKazanilanKaydet(int deger) async =>
      (await _prefs).setInt(_kSonKazanilan, deger);

  Future<List<String>> sahipOlunanlariGetir() async =>
      (await _prefs).getStringList(_kSahipOlunan) ?? <String>[];
  Future<void> sahipOlunanlariKaydet(List<String> idler) async =>
      (await _prefs).setStringList(_kSahipOlunan, idler);

  Future<String?> kusanilanZirhGetir() async => (await _prefs).getString(_kZirh);
  Future<String?> kusanilanKilicGetir() async =>
      (await _prefs).getString(_kKilic);

  Future<void> kusanilanZirhKaydet(String? id) async {
    final p = await _prefs;
    if (id == null) {
      await p.remove(_kZirh);
    } else {
      await p.setString(_kZirh, id);
    }
  }

  Future<void> kusanilanKilicKaydet(String? id) async {
    final p = await _prefs;
    if (id == null) {
      await p.remove(_kKilic);
    } else {
      await p.setString(_kKilic, id);
    }
  }
}
