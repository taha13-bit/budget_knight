import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../widgetlar/components/customcard.dart';

class IstatistikEkrani extends StatelessWidget {
  const IstatistikEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final oyun = context.watch<OyunDurumu>();

    final Map<String, double> kategoriToplam = {};
    for (final h in oyun.harcamalar) {
      kategoriToplam[h.kategori] = (kategoriToplam[h.kategori] ?? 0) + h.tutar;
    }
    final toplam = oyun.toplamHarcama;
    final kategoriler = kategoriToplam.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _OzetKart(
                  baslik: 'Toplam Harcama',
                  deger: '${toplam.toStringAsFixed(0)} ₺',
                  ikon: Icons.shopping_cart,
                  renk: Colors.red,
                ),
              ),
              Expanded(
                child: _OzetKart(
                  baslik: 'Kalan Can',
                  deger: '${oyun.kalanCan.toStringAsFixed(0)} ₺',
                  ikon: Icons.favorite,
                  renk: Colors.green,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: _OzetKart(
                  baslik: 'Altın',
                  deger: '${oyun.altin}',
                  ikon: Icons.monetization_on,
                  renk: Colors.amber,
                ),
              ),
              Expanded(
                child: _OzetKart(
                  baslik: 'Kayıt',
                  deger: '${oyun.harcamaSayisi}',
                  ikon: Icons.receipt_long,
                  renk: Colors.blueGrey,
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(18, 12, 18, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kategori Dağılımı',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          if (kategoriler.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Henüz harcama yok.'),
            )
          else
            ...kategoriler.map(
              (e) => CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            e.key,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          '${e.value.toStringAsFixed(0)} ₺',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: toplam <= 0 ? 0.0 : e.value / toplam,
                        minHeight: 12,
                        backgroundColor: Colors.grey.shade300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _OzetKart extends StatelessWidget {
  final String baslik;
  final String deger;
  final IconData ikon;
  final Color renk;

  const _OzetKart({
    required this.baslik,
    required this.deger,
    required this.ikon,
    required this.renk,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        children: [
          Icon(ikon, color: renk, size: 28),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              deger,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            baslik,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
