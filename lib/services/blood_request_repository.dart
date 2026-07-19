import '../models/blood_request.dart';
import 'supabase_service.dart';

class BloodRequestRepository {
  final _client = SupabaseService.client;

  Future<List<BloodRequest>> getOpenRequests() async {
    final rows = await _client
        .from('blood_requests')
        .select()
        .eq('status', 'open')
        .order('created_at', ascending: false);

    final responseRows = await _client.from('request_responses').select('request_id');
    final Map<String, int> counts = {};
    for (final row in (responseRows as List)) {
      final id = row['request_id'] as String;
      counts[id] = (counts[id] ?? 0) + 1;
    }

    return (rows as List).map((row) {
      final map = row as Map<String, dynamic>;
      return BloodRequest.fromMap(map, responseCount: counts[map['id']] ?? 0);
    }).toList();
  }

  /// The single most urgent open request, for the home screen banner.
  Future<BloodRequest?> getMostUrgentOpenRequest() async {
    final rows = await _client
        .from('blood_requests')
        .select()
        .eq('status', 'open')
        .order('created_at', ascending: false)
        .limit(20);

    final list = (rows as List).map((r) => BloodRequest.fromMap(r as Map<String, dynamic>)).toList();
    if (list.isEmpty) return null;

    const urgencyRank = {'Emergency': 0, 'Urgent': 1, 'Normal': 2};
    list.sort((a, b) => (urgencyRank[a.urgency] ?? 3).compareTo(urgencyRank[b.urgency] ?? 3));
    return list.first;
  }

  Future<BloodRequest?> getRequestById(String id) async {
    final row = await _client.from('blood_requests').select().eq('id', id).maybeSingle();
    if (row == null) return null;
    return BloodRequest.fromMap(row);
  }

  Future<List<BloodRequest>> getMyRequests() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return [];
    final rows = await _client
        .from('blood_requests')
        .select()
        .eq('requester_id', userId)
        .order('created_at', ascending: false);
    return (rows as List).map((r) => BloodRequest.fromMap(r as Map<String, dynamic>)).toList();
  }

  Future<String> createRequest({
    required String bloodType,
    required String urgency,
    required String hospital,
    required String notes,
    required int unitsNeeded,
  }) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');
    final row = await _client
        .from('blood_requests')
        .insert({
          'requester_id': userId,
          'blood_type': bloodType,
          'urgency': urgency,
          'hospital': hospital,
          'notes': notes,
          'units_needed': unitsNeeded,
        })
        .select()
        .single();
    return row['id'] as String;
  }

  Future<void> markFulfilled(String requestId) async {
    await _client.from('blood_requests').update({'status': 'fulfilled'}).eq('id', requestId);
  }

  // --- Responses ("I can donate") ---

  Future<List<RequestResponse>> getResponsesForRequest(String requestId) async {
    final rows = await _client
        .from('request_responses')
        .select()
        .eq('request_id', requestId)
        .order('created_at', ascending: true);

    final responses = (rows as List).map((r) => RequestResponse.fromMap(r as Map<String, dynamic>)).toList();
    if (responses.isEmpty) return responses;

    final donorIds = responses.map((r) => r.donorId).toSet().toList();
    final profileRows = await _client.from('profiles').select('id, full_name').inFilter('id', donorIds);
    final Map<String, String> namesById = {
      for (final row in (profileRows as List)) row['id'] as String: row['full_name'] as String? ?? 'A donor',
    };

    return responses
        .map((r) => RequestResponse.fromMap(
              {
                'id': r.id,
                'request_id': r.requestId,
                'donor_id': r.donorId,
                'status': r.status,
                'created_at': r.createdAt.toIso8601String(),
              },
              donorName: namesById[r.donorId],
            ))
        .toList();
  }

  Future<RequestResponse?> getMyResponseForRequest(String requestId) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return null;
    final row = await _client
        .from('request_responses')
        .select()
        .eq('request_id', requestId)
        .eq('donor_id', userId)
        .maybeSingle();
    if (row == null) return null;
    return RequestResponse.fromMap(row);
  }

  Future<void> offerToDonate(String requestId) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');
    await _client.from('request_responses').insert({
      'request_id': requestId,
      'donor_id': userId,
      'status': 'offered',
    });
  }

  Future<void> acceptResponse(String responseId) async {
    await _client.from('request_responses').update({'status': 'accepted'}).eq('id', responseId);
  }
}
