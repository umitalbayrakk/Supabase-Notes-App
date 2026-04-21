import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final client = Supabase.instance.client;

  // REGISTER
  Future<AuthResponse> signUp(String email, String password) async {
    final response = await client.auth.signUp(email: email, password: password);

    if (response.user == null) {
      throw Exception("Register failed");
    }

    return response;
  }

  // LOGIN (FIXED)
  Future<AuthResponse> signIn(String email, String password) async {
    final response = await client.auth.signInWithPassword(email: email, password: password);

    print("SESSION: ${response.session}");
    print("USER: ${response.user}");

    if (response.session == null) {
      throw Exception("Login failed - session null");
    }

    return response;
  }

  // LOGOUT
  Future<void> signOut() async {
    await client.auth.signOut();
  }

  // CURRENT USER
  User? get currentUser => client.auth.currentUser;

  // CURRENT SESSION (EKLEDİK)
  Session? get currentSession => client.auth.currentSession;
}
