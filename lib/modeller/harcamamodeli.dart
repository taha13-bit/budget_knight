class HarcamaModeli {
  final int? id;
  final String baslik;
  final double tutar;
  final String kategori;
  final DateTime tarih;

  const HarcamaModeli({
    this.id,
    required this.baslik,
    required this.tutar,
    required this.kategori,
    required this.tarih,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'baslik': baslik,
      'tutar': tutar,
      'kategori': kategori,
      'tarih': tarih.millisecondsSinceEpoch,
    };
  }

  factory HarcamaModeli.fromMap(Map<String, dynamic> map) {
    return HarcamaModeli(
      id: map['id'] as int?,
      baslik: map['baslik'] as String,
      tutar: (map['tutar'] as num).toDouble(),
      kategori: map['kategori'] as String,
      tarih: DateTime.fromMillisecondsSinceEpoch(map['tarih'] as int),
    );
  }

  String get tarihMetni =>
      '${tarih.day.toString().padLeft(2, '0')}/'
      '${tarih.month.toString().padLeft(2, '0')}/${tarih.year}';
}
