import '../models/app_badge.dart';
import 'supabase_service.dart';

class BadgeRepository {
  final _client = SupabaseService.client;

  /// Returns every badge in the catalog, flagged with whether the
  /// current user has earned it (and when).
  Future<List<AppBadge>> getMyBadges() async {
    final userId = SupabaseService.currentUser?.id;

    final allBadges = await _client.from('badges').select().order('category');

    final Map<String, DateTime> earnedMap = {};
    if (userId != null) {
      final earnedRows = await _client
          .from('user_badges')
          .select('badge_id, earned_at')
          .eq('user_id', userId);
      for (final row in (earnedRows as List)) {
        earnedMap[row['badge_id'] as String] =
            DateTime.parse(row['earned_at'] as String);
      }
    }

    return (allBadges as List).map((row) {
      final map = row as Map<String, dynamic>;
      final earnedAt = earnedMap[map['id']];
      return AppBadge.fromMap(map, earned: earnedAt != null, earnedAt: earnedAt);
    }).toList();
  }
}
