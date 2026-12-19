import 'package:flutter/material.dart';

import '../../ekranlar/anaekran.dart';
import '../../ekranlar/butceekrani.dart';
import '../../ekranlar/istatistikekrani.dart';
import '../../ekranlar/marketekrani.dart';
import 'customappbar.dart';
import 'customappdrawer.dart';
import 'custombottomnavbar.dart';

class AnaIskelet extends StatefulWidget {
  const AnaIskelet({super.key});

  @override
  State<AnaIskelet> createState() => _AnaIskeletState();
}

class _AnaIskeletState extends State<AnaIskelet> {
  int _seciliIndeks = 0;

  static const List<Widget> _ekranlar = [
    AnaEkran(),
    ButceEkrani(),
    MarketEkrani(),
    IstatistikEkrani(),
  ];

  void _sekmeSec(int indeks) {
    setState(() => _seciliIndeks = indeks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: CustomAppDrawer(onSekmeSec: _sekmeSec),
      body: IndexedStack(index: _seciliIndeks, children: _ekranlar),
      bottomNavigationBar: CustomBottomNavBar(
        seciliIndeks: _seciliIndeks,
        onDegisti: _sekmeSec,
      ),
    );
  }
}
