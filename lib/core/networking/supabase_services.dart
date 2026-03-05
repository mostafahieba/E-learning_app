import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServices {
  static const String url = 'https://lpzemqgfrtzykiepdczk.supabase.co';
  static const String apikey = 'sb_publishable_D1VvDNXsPrhGbbN6EOASKA_sHjrTwWR';

  static init()async{
   await Supabase.initialize(url: url, anonKey: apikey);
  }
}
