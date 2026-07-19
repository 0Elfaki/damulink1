import '../models/donation.dart';
import 'supabase_service.dart';

class DonationRepository {
  final _client = SupabaseService.client;

  Future<List<Donation>> getMyDonations() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return [];
    final rows = await _client
        .from('donations')
        .select()
        .eq('user_id', userId)
        .order('donation_date', ascending: false);
    return (rows as List)
        .map((row) => Donation.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> scheduleDonation({
    required DateTime date,
    required String location,
    String donationType = 'Whole Blood',
  }) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return;
    await _client.from('donations').insert({
      'user_id': userId,
      'donation_date': date.toIso8601String(),
      'location': location,
      'donation_type': donationType,
      'status': 'scheduled',
    });
  }
}
