import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://ryqzuscrmuutwtcwlofu.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ5cXp1c2NybXV1dHd0Y3dsb2Z1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgxNjczMjAsImV4cCI6MjA3Mzc0MzMyMH0.GuLerP2JBhDv08oRpDxM3Kp97ZDXpl_VbDNT_PqRTrw';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
