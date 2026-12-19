import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../durum/temadurumu.dart';
import '../../modeller/profilmodeli.dart';

class CustomAppDrawer extends StatelessWidget {
  final ValueChanged<int>? onSekmeSec;

  const CustomAppDrawer({super.key, this.onSekmeSec});

  @override
  Widget build(BuildContext context) {
    final profil = context.read<ProfilModeli>();
    final ImageProvider foto = profil.fotoAgdaMi
        ? NetworkImage(profil.fotoYolu)
        : AssetImage(profil.fotoYolu);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              profil.tamAd,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(profil.email, overflow: TextOverflow.ellipsis),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: foto,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Ana Ekran'),
            onTap: () {
              Navigator.pop(context);
              onSekmeSec?.call(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Bütçe'),
            onTap: () {
              Navigator.pop(context);
              onSekmeSec?.call(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.storefront),
            title: const Text('Market'),
            onTap: () {
              Navigator.pop(context);
              onSekmeSec?.call(2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('İstatistik'),
            onTap: () {
              Navigator.pop(context);
              onSekmeSec?.call(3);
            },
          ),
          const Divider(),
          Consumer<TemaDurumu>(
            builder: (context, tema, _) => SwitchListTile(
              secondary:
                  Icon(tema.karanlikMi ? Icons.dark_mode : Icons.light_mode),
              title: const Text('Karanlık Mod'),
              value: tema.karanlikMi,
              onChanged: (_) => tema.degistir(),
            ),
          ),
        ],
      ),
    );
  }
}
