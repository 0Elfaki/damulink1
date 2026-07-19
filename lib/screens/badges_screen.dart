import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/app_badge.dart';
import '../services/badge_repository.dart';
import '../services/share_service.dart';
import '../widgets/shareable_achievement_card.dart';

class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen> {
  final _badgeRepository = BadgeRepository();
  final GlobalKey _shareCardKey = GlobalKey();
  List<AppBadge> _badges = [];
  bool _isLoading = true;
  AppBadge? _cardForShare;

  static const Map<String, IconData> _categoryIcons = {
    'General': Icons.emoji_events,
    'Donations': Icons.military_tech,
    'Social': Icons.diversity_3,
    'Seasonal': Icons.workspace_premium,
    'Milestones': Icons.stars,
  };

  @override
  void initState() {
    super.initState();
    _loadBadges();
  }

  Future<void> _loadBadges() async {
    setState(() => _isLoading = true);
    final badges = await _badgeRepository.getMyBadges();
    if (mounted) {
      setState(() {
        _badges = badges;
        _isLoading = false;
      });
    }
  }

  Map<String, List<AppBadge>> get _byCategory {
    final Map<String, List<AppBadge>> grouped = {};
    for (final badge in _badges) {
      grouped.putIfAbsent(badge.category, () => []).add(badge);
    }
    return grouped;
  }

  Future<void> _shareBadge(AppBadge badge) async {
    setState(() => _cardForShare = badge);
    // Let the offscreen card build for a frame before capturing it.
    await Future.delayed(const Duration(milliseconds: 60));
    await ShareService.shareWidgetAsImage(
      _shareCardKey,
      text: 'I just earned the "${badge.name}" badge on DamuLink! 🩸',
      fileName: 'damulink_badge_${badge.code}.png',
    );
    if (mounted) setState(() => _cardForShare = null);
  }

  void _openBadgeDetail(AppBadge badge) {
    if (!badge.earned) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.heroGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(
                _categoryIcons[badge.category] ?? Icons.emoji_events,
                size: 48,
                color: AppColors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              badge.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              badge.category,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _shareBadge(badge);
                },
                icon: const Icon(Icons.share, color: AppColors.white),
                label: const Text('SHARE THIS BADGE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _byCategory;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Text(
          'Badges',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.person_outline,
              size: 32,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _loadBadges,
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                : grouped.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        children: const [
                          SizedBox(height: 60),
                          Center(
                            child: Text(
                              'No badges yet. Donate to start earning trophies!',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                        ],
                      )
                    : ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        children: grouped.entries.map((entry) {
                          return _buildCategoryCard(entry.key, entry.value);
                        }).toList(),
                      ),
          ),
          // Offscreen shareable card, captured to an image on share.
          if (_cardForShare != null)
            Positioned(
              left: -1000,
              child: RepaintBoundary(
                key: _shareCardKey,
                child: ShareableAchievementCard(
                  icon: _categoryIcons[_cardForShare!.category] ?? Icons.emoji_events,
                  title: _cardForShare!.name,
                  subtitle: '${_cardForShare!.category} badge earned on DamuLink',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String category, List<AppBadge> badges) {
    final earnedCount = badges.where((b) => b.earned).length;
    final icon = _categoryIcons[category] ?? Icons.emoji_events;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '$earnedCount / ${badges.length}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - 16) / 3;
              return Wrap(
                spacing: 8,
                runSpacing: 12,
                children: badges.map((badge) {
                  return SizedBox(
                    width: itemWidth,
                    child: InkWell(
                      onTap: () => _openBadgeDetail(badge),
                      borderRadius: BorderRadius.circular(30),
                      child: Column(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: badge.earned ? AppColors.heroGradient : null,
                              color: badge.earned ? null : AppColors.background,
                              border: Border.all(
                                color: badge.earned ? AppColors.primaryDark : AppColors.border,
                                width: 2,
                              ),
                              boxShadow: badge.earned
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.35),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Icon(
                              badge.earned ? icon : Icons.lock_outline,
                              size: 24,
                              color: badge.earned ? AppColors.white : AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            badge.name,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: badge.earned ? FontWeight.w700 : FontWeight.normal,
                              color: badge.earned ? AppColors.textPrimary : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
