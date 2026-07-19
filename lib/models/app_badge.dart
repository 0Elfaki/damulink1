/// Named AppBadge (not Badge) to avoid clashing with Flutter's
/// built-in material Badge widget.
class AppBadge {
  final String id;
  final String code;
  final String name;
  final String category;
  final bool earned;
  final DateTime? earnedAt;

  AppBadge({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    this.earned = false,
    this.earnedAt,
  });

  factory AppBadge.fromMap(Map<String, dynamic> map, {bool earned = false, DateTime? earnedAt}) {
    return AppBadge(
      id: map['id'] as String,
      code: map['code'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      earned: earned,
      earnedAt: earnedAt,
    );
  }
}
