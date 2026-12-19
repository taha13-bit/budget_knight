class ProfilModeli {
  final int id;
  final String ad;
  final String soyad;
  final String email;
  final String fotoYolu;

  const ProfilModeli({
    required this.id,
    required this.ad,
    required this.soyad,
    required this.email,
    required this.fotoYolu,
  });

  String get tamAd => '$ad $soyad';

  bool get fotoAgdaMi => fotoYolu.startsWith('http');

  Map<String, dynamic> toMap() => {
        'id': id,
        'ad': ad,
        'soyad': soyad,
        'email': email,
        'fotoYolu': fotoYolu,
      };

  factory ProfilModeli.fromMap(Map<String, dynamic> map) => ProfilModeli(
        id: map['id'] as int,
        ad: map['ad'] as String,
        soyad: map['soyad'] as String,
        email: map['email'] as String,
        fotoYolu: map['fotoYolu'] as String,
      );
}
