class Profile {
  final String id;
  final String fullName;
  final String? donorId;
  final String? bloodType;
  final int points;
  final String role; // 'donor' | 'organizer' | 'admin'
  final String? avatarUrl;
  final DateTime createdAt;

  Profile({
    required this.id,
    required this.fullName,
    this.donorId,
    this.bloodType,
    this.points = 0,
    this.role = 'donor',
    this.avatarUrl,
    required this.createdAt,
  });

  bool get canOrganizeCampaigns => role == 'organizer' || role == 'admin';

  factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      id: map['id'] as String,
      fullName: map['full_name'] as String? ?? '',
      donorId: map['donor_id'] as String?,
      bloodType: map['blood_type'] as String?,
      points: map['points'] as int? ?? 0,
      role: map['role'] as String? ?? 'donor',
      avatarUrl: map['avatar_url'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'full_name': fullName,
      'donor_id': donorId,
      'blood_type': bloodType,
      'points': points,
      'avatar_url': avatarUrl,
    };
  }
}
