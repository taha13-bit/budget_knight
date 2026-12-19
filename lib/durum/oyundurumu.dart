import 'package:flutter/material.dart';

import '../modeller/harcamamodeli.dart';
import '../modeller/karaktermodeli.dart';
import '../modeller/marketurunmodeli.dart';
import '../servisler/sharedpreferencesservice.dart';
import '../servisler/sqliteservice.dart';

class OyunDurumu extends ChangeNotifier {
  final SqliteService _sqlite;
  final SharedPreferencesService _prefs;

  OyunDurumu({
    required SqliteService sqlite,
    required SharedPreferencesService prefs,
  })  : _sqlite = sqlite,
        _prefs = prefs;

  double _aylikButce = 3000;
  double _toplamHarcama = 0;
  int _altin = 0;
  int _sonKazanilanAltin = 0;
  List<HarcamaModeli> _harcamalar = [];
  Set<String> _sahipOlunanUrunler = {};
  String? _kusanilanZirhId;
  String? _kusanilanKilicId;

  double get aylikButce => _aylikButce;
  double get toplamHarcama => _toplamHarcama;
  int get altin => _altin;
  List<HarcamaModeli> get harcamalar => List.unmodifiable(_harcamalar);
  int get harcamaSayisi => _harcamalar.length;
  String? get kusanilanZirhId => _kusanilanZirhId;
  String? get kusanilanKilicId => _kusanilanKilicId;

  KarakterModeli get karakter => KarakterModeli(
        aylikButce: _aylikButce,
        toplamHarcama: _toplamHarcama,
        altin: _altin,
      );

  double get kalanCan => karakter.kalanCan;
  double get canYuzdesi => karakter.canYuzdesi;
  Color get canRengi => karakter.canRengi;
  bool get oluMu => karakter.oluMu;

  bool sahipMi(String urunId) => _sahipOlunanUrunler.contains(urunId);
  bool kusanildiMi(String urunId) =>
      _kusanilanZirhId == urunId || _kusanilanKilicId == urunId;

  Future<void> basla() async {
    _aylikButce = await _prefs.butceGetir();
    _altin = await _prefs.altinGetir();
    _sonKazanilanAltin = await _prefs.sonKazanilanGetir();
    _sahipOlunanUrunler = (await _prefs.sahipOlunanlariGetir()).toSet();
    _kusanilanZirhId = await _prefs.kusanilanZirhGetir();
    _kusanilanKilicId = await _prefs.kusanilanKilicGetir();
    _harcamalar = await _sqlite.harcamalariGetir();
    _toplamHarcama = _harcamalar.fold(0.0, (toplam, h) => toplam + h.tutar);
    notifyListeners();
  }

  Future<void> harcamaEkle(HarcamaModeli harcama) async {
    final id = await _sqlite.harcamaEkle(harcama);
    final eklenen = HarcamaModeli(
      id: id,
      baslik: harcama.baslik,
      tutar: harcama.tutar,
      kategori: harcama.kategori,
      tarih: harcama.tarih,
    );
    _harcamalar = [eklenen, ..._harcamalar];
    _toplamHarcama += harcama.tutar;
    await _altiniGuncelle();
    notifyListeners();
  }

  Future<void> harcamaSil(int id) async {
    await _sqlite.harcamaSil(id);
    _harcamalar = _harcamalar.where((h) => h.id != id).toList();
    _toplamHarcama = _harcamalar.fold(0.0, (toplam, h) => toplam + h.tutar);
    await _altiniGuncelle();
    notifyListeners();
  }

  Future<void> butceAyarla(double yeniButce) async {
    _aylikButce = yeniButce;
    await _prefs.butceKaydet(yeniButce);
    await _altiniGuncelle();
    notifyListeners();
  }

  Future<void> _altiniGuncelle() async {
    final bugun = DateTime.now().day;
    final gunlukLimit = _aylikButce / 30.0;
    final beklenenHarcama = gunlukLimit * bugun;
    final tasarruf = beklenenHarcama - _toplamHarcama;
    final yeniKazanilan = tasarruf > 0 ? (tasarruf / 100).floor() : 0;
    if (yeniKazanilan > _sonKazanilanAltin) {
      _altin += yeniKazanilan - _sonKazanilanAltin;
      _sonKazanilanAltin = yeniKazanilan;
      await _prefs.sonKazanilanKaydet(_sonKazanilanAltin);
      await _prefs.altinKaydet(_altin);
    }
  }

  Future<bool> satinAl(MarketUrunModeli urun) async {
    if (_sahipOlunanUrunler.contains(urun.id)) return true;
    if (_altin < urun.fiyat) return false;
    _altin -= urun.fiyat;
    _sahipOlunanUrunler.add(urun.id);
    await _prefs.altinKaydet(_altin);
    await _prefs.sahipOlunanlariKaydet(_sahipOlunanUrunler.toList());
    notifyListeners();
    return true;
  }

  Future<void> kusan(MarketUrunModeli urun) async {
    if (!_sahipOlunanUrunler.contains(urun.id)) return;
    if (urun.zirhMi) {
      _kusanilanZirhId = urun.id;
      await _prefs.kusanilanZirhKaydet(urun.id);
    } else {
      _kusanilanKilicId = urun.id;
      await _prefs.kusanilanKilicKaydet(urun.id);
    }
    notifyListeners();
  }
}
