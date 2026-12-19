import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../durum/temadurumu.dart';
import '../../servisler/firebaseservice.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  final _firebase = FirebaseService();
  late final Stream<String> _temaAdiAkisi = _firebase.temaAdiniDinle();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: StreamBuilder<String>(
        stream: _temaAdiAkisi,
        builder: (context, anlik) {
          final ad = anlik.data ?? 'Budget Knight';
          return Text(ad, overflow: TextOverflow.ellipsis);
        },
      ),
      actions: [
        Consumer<TemaDurumu>(
          builder: (context, tema, _) => IconButton(
            tooltip: tema.karanlikMi ? 'Açık tema' : 'Koyu tema',
            icon: Icon(tema.karanlikMi ? Icons.light_mode : Icons.dark_mode),
            onPressed: tema.degistir,
          ),
        ),
      ],
    );
  }
}
