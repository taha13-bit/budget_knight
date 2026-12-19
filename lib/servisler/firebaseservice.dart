import 'package:cloud_firestore/cloud_firestore.dart';

import '../modeller/marketurunmodeli.dart';

class FirebaseService {
  static bool hazir = false;

  Stream<List<MarketUrunModeli>> marketUrunleriniDinle() {
    if (!hazir) return Stream.value(const <MarketUrunModeli>[]);
    return FirebaseFirestore.instance
        .collection('market_urunleri')
        .orderBy('fiyat')
        .snapshots()
        .map((anlik) =>
            anlik.docs.map(MarketUrunModeli.fromFirestore).toList());
  }

  Stream<String> temaAdiniDinle() {
    if (!hazir) return Stream.value('Budget Knight');
    return FirebaseFirestore.instance
        .collection('ayarlar')
        .doc('tema')
        .snapshots()
        .map((doc) =>
            (doc.data()?['uygulamaAdi'] as String?) ?? 'Budget Knight');
  }
}
