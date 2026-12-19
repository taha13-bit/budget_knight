import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../durum/oyundurumu.dart';
import '../modeller/marketurunmodeli.dart';
import '../servisler/firebaseservice.dart';
import '../widgetlar/components/custombutton.dart';
import '../widgetlar/components/customcard.dart';

class MarketEkrani extends StatefulWidget {
  const MarketEkrani({super.key});

  @override
  State<MarketEkrani> createState() => _MarketEkraniState();
}

class _MarketEkraniState extends State<MarketEkrani> {
  final _firebase = FirebaseService();
  late final Stream<List<MarketUrunModeli>> _urunAkisi =
      _firebase.marketUrunleriniDinle();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const _KarakterOnizleme(),
        Expanded(
          child: StreamBuilder<List<MarketUrunModeli>>(
            stream: _urunAkisi,
            builder: (context, anlik) {
              if (anlik.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final urunler = anlik.data ?? const <MarketUrunModeli>[];
              if (urunler.isEmpty) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Market boş.\nFirebase Firestore\'a "market_urunleri" '
                      'ekleyin (bkz. KURULUM.md).',
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.58,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: urunler.length,
                itemBuilder: (context, i) => _UrunKarti(urun: urunler[i]),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _KarakterOnizleme extends StatelessWidget {
  const _KarakterOnizleme();

  @override
  Widget build(BuildContext context) {
    final oyun = context.watch<OyunDurumu>();
    return CustomCard(
      child: Row(
        children: [
          Image.asset(
            'assets/images/karakter.png',
            width: 84,
            height: 84,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.shield,
              size: 84,
              color: Colors.blueGrey,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Şövalyen',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.monetization_on,
                        color: Colors.amber, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      '${oyun.altin} Altın',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Zırh: ${oyun.kusanilanZirhId != null ? "✓" : "—"}   '
                  'Kılıç: ${oyun.kusanilanKilicId != null ? "✓" : "—"}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UrunKarti extends StatelessWidget {
  final MarketUrunModeli urun;
  const _UrunKarti({required this.urun});

  @override
  Widget build(BuildContext context) {
    final oyun = context.watch<OyunDurumu>();
    final sahip = oyun.sahipMi(urun.id);
    final kusanildi = oyun.kusanildiMi(urun.id);
    final alinabilir = oyun.altin >= urun.fiyat;

    return CustomCard(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: urun.gorselUrl.isEmpty
                ? Icon(
                    urun.zirhMi ? Icons.shield : Icons.colorize,
                    size: 56,
                    color: Colors.blueGrey,
                  )
                : Image.network(
                    urun.gorselUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.broken_image,
                      size: 48,
                      color: Colors.grey,
                    ),
                    loadingBuilder: (context, child, progress) =>
                        progress == null
                            ? child
                            : const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            urun.ad,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            urun.aciklama,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.monetization_on, color: Colors.amber, size: 16),
              const SizedBox(width: 4),
              Text(
                '${urun.fiyat}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CustomButton(
            etiket: sahip ? (kusanildi ? 'Kuşanıldı' : 'Kuşan') : 'Satın Al',
            aktif: sahip ? !kusanildi : alinabilir,
            renk: sahip ? Colors.green : null,
            onTap: () async {
              final messenger = ScaffoldMessenger.of(context);
              if (!sahip) {
                final basarili = await oyun.satinAl(urun);
                messenger.showSnackBar(SnackBar(
                  content: Text(
                    basarili ? '${urun.ad} satın alındı!' : 'Yetersiz altın!',
                  ),
                  duration: const Duration(seconds: 1),
                ));
              } else if (!kusanildi) {
                await oyun.kusan(urun);
                messenger.showSnackBar(SnackBar(
                  content: Text('${urun.ad} kuşanıldı!'),
                  duration: const Duration(seconds: 1),
                ));
              }
            },
          ),
        ],
      ),
    );
  }
}
