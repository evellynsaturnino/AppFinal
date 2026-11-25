
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String url = 'https://lmnujcspxyroofrtelfu.supabase.co/rest/v1/';
  static const String anonKey = 'sb_publishable_ljt7xwaUlAland65bt2ZVg_5S5XO1a3';

  static Future<void> inicializar() async {
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
