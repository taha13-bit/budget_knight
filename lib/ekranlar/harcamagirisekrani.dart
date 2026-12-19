import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../modeller/harcamamodeli.dart';
import '../widgetlar/components/custombutton.dart';

class HarcamaGirisEkrani extends StatefulWidget {
  const HarcamaGirisEkrani({super.key});

  @override
  State<HarcamaGirisEkrani> createState() => _HarcamaGirisEkraniState();
}

class _HarcamaGirisEkraniState extends State<HarcamaGirisEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _baslikKontrol = TextEditingController();
  final _tutarKontrol = TextEditingController();
  String _kategori = 'Yemek';

  static const _kategoriler = ['Yemek', 'Ulaşım', 'Eğlence', 'Diğer'];

  @override
  void dispose() {
    _baslikKontrol.dispose();
    _tutarKontrol.dispose();
    super.dispose();
  }

  Future<void> _kaydet() async {
    if (!_formAnahtari.currentState!.validate()) return;
    final harcama = HarcamaModeli(
      baslik: _baslikKontrol.text.trim(),
      tutar: double.parse(_tutarKontrol.text.replaceAll(',', '.')),
      kategori: _kategori,
      tarih: DateTime.now(),
    );
    await context.read<OyunDurumu>().harcamaEkle(harcama);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Harcama')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formAnahtari,
          child: Column(
            children: [
              TextFormField(
                controller: _baslikKontrol,
                decoration: const InputDecoration(
                  labelText: 'Başlık',
                  hintText: 'Örn: Market alışverişi',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                textInputAction: TextInputAction.next,
                validator: (d) =>
                    (d == null || d.trim().isEmpty) ? 'Başlık girin' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _tutarKontrol,
                decoration: const InputDecoration(
                  labelText: 'Tutar (₺)',
                  hintText: 'Örn: 150',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.payments),
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                validator: (d) {
                  if (d == null || d.trim().isEmpty) return 'Tutar girin';
                  final deger = double.tryParse(d.replaceAll(',', '.'));
                  if (deger == null || deger <= 0) {
                    return 'Geçerli bir tutar girin';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: _kategoriler
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),
                onChanged: (d) => setState(() => _kategori = d ?? 'Yemek'),
              ),
              const SizedBox(height: 24),
              CustomButton(
                etiket: 'Kaydet',
                ikon: Icons.check,
                onTap: _kaydet,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
