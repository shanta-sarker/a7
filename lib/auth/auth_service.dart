import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Sign In
  Future<void> signIn(String email, String password) async {
    await supabase.auth.signInWithPassword(email: email, password: password);
  }

  // Sign Up
  Future<void> signUp(String email, String password) async {
    await supabase.auth.signUp(email: email, password: password);
  }
}
