import '../services/supabase_service.dart';

/// Wraps Supabase Auth calls used by the login/signup/splash screens.
class AuthRepository {
  final _auth = SupabaseService.auth;

  bool get isLoggedIn => SupabaseService.isLoggedIn;

  Stream<bool> get authStateChanges =>
      _auth.onAuthStateChange.map((state) => state.session != null);

  Future<void> signIn({required String email, required String password}) async {
    await _auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
    String? donorId,
  }) async {
    final response = await _auth.signUp(email: email, password: password);
    final userId = response.user?.id;
    if (userId != null) {
      // Create the matching profile row. If you'd rather do this
      // automatically, add a Postgres trigger on auth.users insert instead
      // (see the SQL schema notes) and delete this block.
      await SupabaseService.client.from('profiles').insert({
        'id': userId,
        'full_name': fullName,
        'donor_id': donorId,
        'points': 0,
      });
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
