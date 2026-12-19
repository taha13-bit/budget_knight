import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int seciliIndeks;
  final ValueChanged<int> onDegisti;

  const CustomBottomNavBar({
    super.key,
    required this.seciliIndeks,
    required this.onDegisti,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: seciliIndeks,
      onTap: onDegisti,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Ekran'),
        BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet), label: 'Bütçe'),
        BottomNavigationBarItem(icon: Icon(Icons.storefront), label: 'Market'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'İstatistik'),
      ],
    );
  }
}
