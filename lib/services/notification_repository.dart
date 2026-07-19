import '../models/app_notification.dart';
import 'supabase_service.dart';

class NotificationRepository {
  final _client = SupabaseService.client;

  Future<List<AppNotification>> getMyNotifications() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return [];
    final rows = await _client
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return (rows as List).map((r) => AppNotification.fromMap(r as Map<String, dynamic>)).toList();
  }

  Future<int> getUnreadCount() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return 0;
    final rows = await _client
        .from('notifications')
        .select('id')
        .eq('user_id', userId)
        .eq('is_read', false);
    return (rows as List).length;
  }

  Future<void> markAsRead(String id) async {
    await _client.from('notifications').update({'is_read': true}).eq('id', id);
  }

  Future<void> markAllAsRead() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return;
    await _client.from('notifications').update({'is_read': true}).eq('user_id', userId).eq('is_read', false);
  }
}
