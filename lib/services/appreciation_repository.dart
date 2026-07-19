import '../models/appreciation.dart';
import 'supabase_service.dart';

class AppreciationRepository {
  final _client = SupabaseService.client;

  Future<List<Appreciation>> getAppreciations({int limit = 50}) async {
    final rows = await _client
        .from('appreciations')
        .select()
        .order('created_at', ascending: false)
        .limit(limit);

    final list = (rows as List).map((r) => Appreciation.fromMap(r as Map<String, dynamic>)).toList();
    if (list.isEmpty) return list;

    final userIds = list.map((a) => a.fromUserId).toSet().toList();
    final profileRows = await _client.from('profiles').select('id, full_name').inFilter('id', userIds);
    final Map<String, String> namesById = {
      for (final row in (profileRows as List)) row['id'] as String: row['full_name'] as String? ?? 'A DamuLink donor',
    };

    return list
        .map((a) => Appreciation.fromMap(
              {
                'id': a.id,
                'from_user_id': a.fromUserId,
                'message': a.message,
                'emoji': a.emoji,
                'created_at': a.createdAt.toIso8601String(),
              },
              fromUserName: namesById[a.fromUserId],
            ))
        .toList();
  }

  Future<void> postAppreciation({required String message, String emoji = '🙏'}) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');
    await _client.from('appreciations').insert({
      'from_user_id': userId,
      'message': message,
      'emoji': emoji,
    });
  }
}
