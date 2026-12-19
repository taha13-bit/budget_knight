import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../modeller/harcamamodeli.dart';
import '../modeller/profilmodeli.dart';

class SqliteService {
  static Database? _db;

  Future<Database> get database async {
    _db ??= await _veritabaniniAc();
    return _db!;
  }

  Future<Database> _veritabaniniAc() async {
    final yol = join(await getDatabasesPath(), 'budget_knight.db');
    return openDatabase(yol, version: 1, onCreate: _olustur);
  }

  Future<void> _olustur(Database db, int versiyon) async {
    await db.execute('''
      CREATE TABLE profil(
        id INTEGER PRIMARY KEY,
        ad TEXT NOT NULL,
        soyad TEXT NOT NULL,
        email TEXT NOT NULL,
        fotoYolu TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE harcamalar(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        baslik TEXT NOT NULL,
        tutar REAL NOT NULL,
        kategori TEXT NOT NULL,
        tarih INTEGER NOT NULL
      )
    ''');
    await db.insert('profil', _seedProfil.toMap());
  }

  static const ProfilModeli _seedProfil = ProfilModeli(
    id: 1,
    ad: 'Sovalye',
    soyad: 'Kullanici',
    email: 'ornek@example.com',
    fotoYolu: 'assets/images/profil.png',
  );

  Future<ProfilModeli> profilGetir() async {
    final db = await database;
    final satirlar =
        await db.query('profil', where: 'id = ?', whereArgs: [1], limit: 1);
    if (satirlar.isEmpty) {
      await db.insert('profil', _seedProfil.toMap());
      return _seedProfil;
    }
    return ProfilModeli.fromMap(satirlar.first);
  }

  Future<int> harcamaEkle(HarcamaModeli harcama) async {
    final db = await database;
    final veri = harcama.toMap()..remove('id');
    return db.insert('harcamalar', veri);
  }

  Future<List<HarcamaModeli>> harcamalariGetir() async {
    final db = await database;
    final satirlar =
        await db.query('harcamalar', orderBy: 'tarih DESC, id DESC');
    return satirlar.map(HarcamaModeli.fromMap).toList();
  }

  Future<int> harcamaSil(int id) async {
    final db = await database;
    return db.delete('harcamalar', where: 'id = ?', whereArgs: [id]);
  }
}
