import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static bool hazir = false;

  static const _bucket = 'oyun-gorselleri';

  String gorselUrlGetir(String dosyaAdi) {
    if (!hazir || dosyaAdi.isEmpty) return '';
    return Supabase.instance.client.storage.from(_bucket).getPublicUrl(dosyaAdi);
  }
}
