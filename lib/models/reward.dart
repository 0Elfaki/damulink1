class Reward {
  final String id;
  final String name;
  final String description;
  final int pointsCost;

  Reward({
    required this.id,
    required this.name,
    required this.description,
    required this.pointsCost,
  });

  factory Reward.fromMap(Map<String, dynamic> map) {
    return Reward(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String? ?? '',
      pointsCost: map['points_cost'] as int? ?? 0,
    );
  }
}
