class Appreciation {
  final String id;
  final String fromUserId;
  final String message;
  final String emoji;
  final DateTime createdAt;
  final String? fromUserName;

  Appreciation({
    required this.id,
    required this.fromUserId,
    required this.message,
    required this.emoji,
    required this.createdAt,
    this.fromUserName,
  });

  factory Appreciation.fromMap(Map<String, dynamic> map, {String? fromUserName}) {
    return Appreciation(
      id: map['id'] as String,
      fromUserId: map['from_user_id'] as String,
      message: map['message'] as String,
      emoji: map['emoji'] as String? ?? '🙏',
      createdAt: DateTime.parse(map['created_at'] as String),
      fromUserName: fromUserName,
    );
  }
}
