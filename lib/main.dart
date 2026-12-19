import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'durum/oyundurumu.dart';
import 'durum/temadurumu.dart';
import 'firebase_options.dart';
import 'gizli_ayarlar.dart';
import 'modeller/profilmodeli.dart';
import 'servisler/firebaseservice.dart';
import 'servisler/sharedpreferencesservice.dart';
import 'servisler/sqliteservice.dart';
import 'servisler/supabaseservice.dart';
import 'widgetlar/global/anaiskelet.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    final secenekler = DefaultFirebaseOptions.currentPlatform;
    if (!secenekler.apiKey.contains('PLACEHOLDER')) {
      await Firebase.initializeApp(options: secenekler);
      FirebaseService.hazir = true;
    } else {
      debugPrint('Firebase yapılandırılmamış — KURULUM.md → flutterfire configure.');
    }
  } catch (e) {
    debugPrint('Firebase başlatılamadı: $e');
  }

  try {
    if (!supabaseUrl.contains('PLACEHOLDER')) {
      await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseAnonKey);
      SupabaseService.hazir = true;
    } else {
      debugPrint('Supabase yapılandırılmamış — KURULUM.md → 2. Supabase.');
    }
  } catch (e) {
    debugPrint('Supabase başlatılamadı: $e');
  }

  final sqlite = SqliteService();
  await sqlite.database;
  final profil = await sqlite.profilGetir();

  final prefs = SharedPreferencesService();
  final karanlik = await prefs.karanlikModMu();

  final oyun = OyunDurumu(sqlite: sqlite, prefs: prefs);
  await oyun.basla();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<OyunDurumu>.value(value: oyun),
        ChangeNotifierProvider<TemaDurumu>(
          create: (_) =>
              TemaDurumu(prefs: prefs, baslangicKaranlik: karanlik),
        ),
        Provider<ProfilModeli>.value(value: profil),
      ],
      child: const BudgetKnightApp(),
    ),
  );
}

class BudgetKnightApp extends StatelessWidget {
  const BudgetKnightApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tema = context.watch<TemaDurumu>();
    return MaterialApp(
      title: 'Budget Knight',
      debugShowCheckedModeBanner: false,
      themeMode: tema.temaModu,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: const AnaIskelet(),
    );
  }
}
