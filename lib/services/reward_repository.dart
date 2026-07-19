import '../models/reward.dart';
import 'supabase_service.dart';

class RewardRepository {
  final _client = SupabaseService.client;

  Future<List<Reward>> getRewards() async {
    final rows = await _client.from('rewards').select().order('points_cost');
    return (rows as List)
        .map((row) => Reward.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> redeemReward(String rewardId) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return;
    // This assumes a Postgres function `redeem_reward(reward_id uuid)`
    // that checks the user has enough points, inserts a redemption row,
    // and decrements points atomically. See the SQL schema notes for why
    // this should happen server-side rather than as two separate client
    // calls (avoids a race where points go negative).
    await _client.rpc('redeem_reward', params: {'reward_id_input': rewardId});
  }
}
