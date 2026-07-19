class BloodRequest {
  final String id;
  final String requesterId;
  final String bloodType;
  final String urgency; // Emergency | Urgent | Normal
  final String hospital;
  final String notes;
  final int unitsNeeded;
  final String status; // open | fulfilled | cancelled
  final DateTime createdAt;
  final int responseCount;

  BloodRequest({
    required this.id,
    required this.requesterId,
    required this.bloodType,
    required this.urgency,
    required this.hospital,
    required this.notes,
    required this.unitsNeeded,
    required this.status,
    required this.createdAt,
    this.responseCount = 0,
  });

  factory BloodRequest.fromMap(Map<String, dynamic> map, {int responseCount = 0}) {
    return BloodRequest(
      id: map['id'] as String,
      requesterId: map['requester_id'] as String,
      bloodType: map['blood_type'] as String,
      urgency: map['urgency'] as String? ?? 'Normal',
      hospital: map['hospital'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
      unitsNeeded: map['units_needed'] as int? ?? 1,
      status: map['status'] as String? ?? 'open',
      createdAt: DateTime.parse(map['created_at'] as String),
      responseCount: responseCount,
    );
  }
}

class RequestResponse {
  final String id;
  final String requestId;
  final String donorId;
  final String status; // offered | accepted | declined
  final DateTime createdAt;
  final String? donorName;

  RequestResponse({
    required this.id,
    required this.requestId,
    required this.donorId,
    required this.status,
    required this.createdAt,
    this.donorName,
  });

  factory RequestResponse.fromMap(Map<String, dynamic> map, {String? donorName}) {
    return RequestResponse(
      id: map['id'] as String,
      requestId: map['request_id'] as String,
      donorId: map['donor_id'] as String,
      status: map['status'] as String? ?? 'offered',
      createdAt: DateTime.parse(map['created_at'] as String),
      donorName: donorName,
    );
  }
}
