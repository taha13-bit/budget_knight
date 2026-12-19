import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../widgetlar/components/customcard.dart';
import 'detayekrani.dart';
import 'harcamagirisekrani.dart';

class AnaEkran extends StatelessWidget {
  const AnaEkran({super.key});

  @override
  Widget build(BuildContext context) {
    final oyun = context.watch<OyunDurumu>();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CanKarti(oyun: oyun),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 4),
              child: Row(
                children: [
                  const Text(
                    'Harcamalar',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    '${oyun.harcamaSayisi} kayıt',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            if (oyun.harcamalar.isEmpty)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    'Henüz harcama yok.\nSağ alttaki "Harcama Ekle" ile başla.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: oyun.harcamalar.length,
                itemBuilder: (context, i) {
                  final h = oyun.harcamalar[i];
                  return CustomCard(
                    padding: EdgeInsets.zero,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetayEkrani(harcama: h),
                      ),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Icon(_kategoriIkonu(h.kategori)),
                      ),
                      title: Text(
                        h.baslik,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '${h.kategori} • ${h.tarihMetni}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(
                        '-${h.tutar.toStringAsFixed(0)} ₺',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HarcamaGirisEkrani()),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Harcama Ekle'),
      ),
    );
  }
}

IconData _kategoriIkonu(String kategori) {
  switch (kategori) {
    case 'Yemek':
      return Icons.restaurant;
    case 'Ulaşım':
      return Icons.directions_bus;
    case 'Eğlence':
      return Icons.movie;
    default:
      return Icons.shopping_bag;
  }
}

class _CanKarti extends StatelessWidget {
  final OyunDurumu oyun;
  const _CanKarti({required this.oyun});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, color: Colors.red),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${oyun.kalanCan.toStringAsFixed(0)} / ${oyun.aylikButce.toStringAsFixed(0)} ₺',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.monetization_on,
                        color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      '${oyun.altin}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: oyun.canYuzdesi,
              minHeight: 22,
              color: oyun.canRengi,
              backgroundColor: Colors.grey.shade300,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            oyun.oluMu
                ? 'Bütçen bitti! Şövalyen düştü 💀'
                : 'Can: %${(oyun.canYuzdesi * 100).toStringAsFixed(0)} — Şövalyeni ayakta tut!',
            style: TextStyle(
              color: oyun.oluMu ? Colors.red : Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
