import 'package:budget_knight/modeller/karaktermodeli.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Kalan can ve can yüzdesi doğru hesaplanır', () {
    const k = KarakterModeli(aylikButce: 3000, toplamHarcama: 1200, altin: 0);
    expect(k.kalanCan, 1800);
    expect(k.canYuzdesi, closeTo(0.6, 0.0001));
    expect(k.oluMu, isFalse);
  });

  test('Bütçe aşılınca can sıfırlanır (şövalye düşer)', () {
    const k = KarakterModeli(aylikButce: 1000, toplamHarcama: 1500, altin: 5);
    expect(k.kalanCan, 0);
    expect(k.canYuzdesi, 0);
    expect(k.oluMu, isTrue);
  });
}
