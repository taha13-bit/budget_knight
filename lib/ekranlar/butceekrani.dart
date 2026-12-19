import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../widgetlar/components/custombutton.dart';
import '../widgetlar/components/customcard.dart';

class ButceEkrani extends StatefulWidget {
  const ButceEkrani({super.key});

  @override
  State<ButceEkrani> createState() => _ButceEkraniState();
}

class _ButceEkraniState extends State<ButceEkrani> {
  late final TextEditingController _denetleyici;

  @override
  void initState() {
    super.initState();
    final oyun = context.read<OyunDurumu>();
    _denetleyici =
        TextEditingController(text: oyun.aylikButce.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _denetleyici.dispose();
    super.dispose();
  }

  Future<void> _kaydet() async {
    final oyun = context.read<OyunDurumu>();
    final messenger = ScaffoldMessenger.of(context);
    final yeni = double.tryParse(_denetleyici.text.replaceAll(',', '.'));
    if (yeni == null || yeni <= 0) {
      messenger.showSnackBar(const SnackBar(
        content: Text('Lütfen geçerli bir bütçe gir.'),
        duration: Duration(seconds: 1),
      ));
      return;
    }
    final oncekiAltin = oyun.altin;
    await oyun.butceAyarla(yeni);
    final kazanilan = oyun.altin - oncekiAltin;
    messenger.showSnackBar(SnackBar(
      content: Text(
        kazanilan > 0
            ? 'Bütçe güncellendi! +$kazanilan altın kazandın 🪙'
            : 'Bütçe ${yeni.toStringAsFixed(0)} ₺ olarak güncellendi.',
      ),
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final oyun = context.watch<OyunDurumu>();
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.account_balance_wallet,
                        color: Colors.indigo),
                    const SizedBox(width: 8),
                    const Text(
                      'Aylık Bütçe',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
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
                            style: const TextStyle(
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _denetleyici,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Aylık bütçe (₺)',
                    prefixIcon: Icon(Icons.savings),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                CustomButton(
                  etiket: 'Bütçeyi Kaydet',
                  onTap: _kaydet,
                ),
              ],
            ),
          ),
          CustomCard(
            child: Row(
              children: [
                const Icon(Icons.lightbulb, color: Colors.amber),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Bütçenin altında kaldıkça her 100 ₺ tasarruf için '
                    '1 altın kazanırsın. Altınla Market\'ten zırh ve kılıç '
                    'satın alabilirsin!',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
