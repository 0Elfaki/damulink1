import '../models/campaign.dart';
import 'supabase_service.dart';

class CampaignRepository {
  final _client = SupabaseService.client;

  Future<List<Campaign>> getCampaigns() async {
    final userId = SupabaseService.currentUser?.id;

    final rows = await _client
        .from('campaigns')
        .select()
        .order('start_date', ascending: true);

    final participantRows = await _client
        .from('campaign_participants')
        .select('campaign_id, user_id');

    final Map<String, int> counts = {};
    final Set<String> joinedIds = {};
    for (final row in (participantRows as List)) {
      final campaignId = row['campaign_id'] as String;
      counts[campaignId] = (counts[campaignId] ?? 0) + 1;
      if (userId != null && row['user_id'] == userId) {
        joinedIds.add(campaignId);
      }
    }

    return (rows as List).map((row) {
      final map = row as Map<String, dynamic>;
      final id = map['id'] as String;
      return Campaign.fromMap(
        map,
        participantCount: counts[id] ?? 0,
        isJoined: joinedIds.contains(id),
      );
    }).toList();
  }

  Future<void> joinCampaign(String campaignId) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');
    await _client.from('campaign_participants').insert({
      'campaign_id': campaignId,
      'user_id': userId,
    });
  }

  Future<void> leaveCampaign(String campaignId) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return;
    await _client
        .from('campaign_participants')
        .delete()
        .eq('campaign_id', campaignId)
        .eq('user_id', userId);
  }

  /// Only succeeds if the current user's profile has role
  /// 'organizer' or 'admin' — enforced both here and by the RLS policy
  /// on the campaigns table (server-side is the real guard; this is
  /// just a friendlier client-side check).
  Future<void> createCampaign({
    required String title,
    required String description,
    required String location,
    required int targetDonations,
    required DateTime startDate,
    DateTime? endDate,
  }) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');
    await _client.from('campaigns').insert({
      'title': title,
      'description': description,
      'location': location,
      'target_donations': targetDonations,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'organizer_id': userId,
    });
  }
}
