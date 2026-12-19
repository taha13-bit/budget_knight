import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../modeller/harcamamodeli.dart';
import '../widgetlar/components/custombutton.dart';
import '../widgetlar/components/customcard.dart';

class DetayEkrani extends StatelessWidget {
  final HarcamaModeli harcama;
  const DetayEkrani({super.key, required this.harcama});

  @override
  Widget build(BuildContext context) {
    final oyun = context.read<OyunDurumu>();
    final etki = oyun.aylikButce <= 0
        ? 0.0
        : (harcama.tutar / oyun.aylikButce).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: const Text('Harcama Detayı')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _DetaySatiri(etiket: 'Başlık', deger: harcama.baslik),
                  _DetaySatiri(
                    etiket: 'Tutar',
                    deger: '${harcama.tutar.toStringAsFixed(2)} ₺',
                  ),
                  _DetaySatiri(etiket: 'Kategori', deger: harcama.kategori),
                  _DetaySatiri(etiket: 'Tarih', deger: harcama.tarihMetni),
                ],
              ),
            ),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bu harcamanın cana etkisi',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: etki,
                      minHeight: 16,
                      color: Colors.red,
                      backgroundColor: Colors.grey.shade300,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('Bütçenin %${(etki * 100).toStringAsFixed(1)}\'i kadar hasar.'),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: CustomButton(
                etiket: 'Harcamayı Sil',
                ikon: Icons.delete,
                renk: Colors.red,
                onTap: () async {
                  if (harcama.id != null) {
                    await oyun.harcamaSil(harcama.id!);
                  }
                  if (context.mounted) Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetaySatiri extends StatelessWidget {
  final String etiket;
  final String deger;
  const _DetaySatiri({required this.etiket, required this.deger});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            etiket,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              deger,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
