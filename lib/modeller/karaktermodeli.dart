import 'package:flutter/material.dart';

class KarakterModeli {
  final double aylikButce;
  final double toplamHarcama;
  final int altin;

  const KarakterModeli({
    required this.aylikButce,
    required this.toplamHarcama,
    required this.altin,
  });

  double get kalanCan =>
      (aylikButce - toplamHarcama).clamp(0, aylikButce).toDouble();

  double get canYuzdesi => aylikButce <= 0 ? 0.0 : kalanCan / aylikButce;

  bool get oluMu => kalanCan <= 0;

  Color get canRengi {
    if (canYuzdesi > 0.5) return Colors.green;
    if (canYuzdesi > 0.2) return Colors.amber;
    return Colors.red;
  }
}
