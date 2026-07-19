class Donation {
  final String id;
  final String userId;
  final DateTime donationDate;
  final String location;
  final String donationType;
  final String status;

  Donation({
    required this.id,
    required this.userId,
    required this.donationDate,
    required this.location,
    required this.donationType,
    required this.status,
  });

  factory Donation.fromMap(Map<String, dynamic> map) {
    return Donation(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      donationDate: DateTime.parse(map['donation_date'] as String),
      location: map['location'] as String? ?? '',
      donationType: map['donation_type'] as String? ?? 'Whole Blood',
      status: map['status'] as String? ?? 'completed',
    );
  }
}
