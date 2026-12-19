import 'package:cloud_firestore/cloud_firestore.dart';

class MarketUrunModeli {
  final String id;
  final String ad;
  final String aciklama;
  final int fiyat;
  final String gorselUrl;
  final String tur;

  const MarketUrunModeli({
    required this.id,
    required this.ad,
    required this.aciklama,
    required this.fiyat,
    required this.gorselUrl,
    required this.tur,
  });

  factory MarketUrunModeli.fromFirestore(DocumentSnapshot doc) {
    final veri = (doc.data() as Map<String, dynamic>?) ?? const {};
    return MarketUrunModeli(
      id: doc.id,
      ad: (veri['ad'] as String?) ?? 'İsimsiz Ürün',
      aciklama: (veri['aciklama'] as String?) ?? '',
      fiyat: (veri['fiyat'] as num?)?.toInt() ?? 0,
      gorselUrl: (veri['gorselUrl'] as String?) ?? '',
      tur: (veri['tur'] as String?) ?? 'zirh',
    );
  }

  bool get zirhMi => tur == 'zirh';
}
