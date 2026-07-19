import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../constants/colors.dart';
import '../models/profile.dart';
import '../services/badge_repository.dart';
import '../services/profile_repository.dart';
import '../services/share_service.dart';
import '../widgets/shareable_achievement_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _profileRepository = ProfileRepository();
  final _badgeRepository = BadgeRepository();
  final _imagePicker = ImagePicker();
  final GlobalKey _shareCardKey = GlobalKey();

  Profile? _profile;
  int _earnedBadgeCount = 0;
  bool _isLoading = true;
  bool _isUploadingAvatar = false;
  bool _showShareCard = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() => _isLoading = true);
    final results = await Future.wait([
      _profileRepository.getCurrentProfile(),
      _badgeRepository.getMyBadges(),
    ]);
    if (mounted) {
      setState(() {
        _profile = results[0] as Profile?;
        _earnedBadgeCount = (results[1] as List).where((b) => b.earned == true).length;
        _isLoading = false;
      });
    }
  }

  Future<void> _pickAndUploadAvatar() async {
    final picked = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (picked == null) return;

    setState(() => _isUploadingAvatar = true);
    try {
      await _profileRepository.uploadAvatar(File(picked.path));
      await _loadProfile();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't upload photo. Please try again.")),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingAvatar = false);
    }
  }

  Future<void> _shareAchievements() async {
    setState(() => _showShareCard = true);
    await Future.delayed(const Duration(milliseconds: 60));
    await ShareService.shareWidgetAsImage(
      _shareCardKey,
      text: "Here's my DamuLink impact so far! 🩸",
      fileName: 'damulink_achievements.png',
    );
    if (mounted) setState(() => _showShareCard = false);
  }

  void _comingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Coming soon.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.calendar_month_outlined, 'label': 'Schedule New Appointment', 'route': '/schedule'},
      {'icon': Icons.credit_card_outlined, 'label': 'Donor Card', 'route': ''},
      {'icon': Icons.map_outlined, 'label': 'Blood Journey', 'route': '/bloodJourney'},
      {'icon': Icons.history_outlined, 'label': 'Donation History', 'route': '/donationHistory'},
      {'icon': Icons.donut_large_outlined, 'label': 'Urgent Requests', 'route': '/urgentRequests'},
      {'icon': Icons.volunteer_activism_outlined, 'label': 'Appreciate', 'route': '/appreciate'},
      {'icon': Icons.campaign_outlined, 'label': 'Campaigns', 'route': '/campaigns'},
      {'icon': Icons.edit_calendar_outlined, 'label': 'Manage Appointments', 'route': ''},
      {'icon': Icons.notifications_outlined, 'label': 'Notification Center', 'route': ''},
      {'icon': Icons.note_outlined, 'label': 'Notes', 'route': ''},
      {'icon': Icons.info_outline, 'label': 'About Donating Blood', 'route': '/aboutDonating'},
      {'icon': Icons.camera_alt_outlined, 'label': 'Capture the Moment', 'route': ''},
      {'icon': Icons.mail_outline, 'label': 'Contact Us', 'route': ''},
      {'icon': Icons.card_giftcard, 'label': 'Rewards', 'route': '/rewards'},
      {'icon': Icons.settings_outlined, 'label': 'Settings', 'route': '/settings'},
    ];

    final displayName = _profile?.fullName.isNotEmpty == true ? _profile!.fullName : 'Your Profile';
    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : '?';
    final donorIdLabel = _profile?.donorId != null ? 'ID: ${_profile!.donorId}' : 'No donor ID on file';
    final avatarUrl = _profile?.avatarUrl;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.settings_outlined,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: _loadProfile,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // User Card
                  Container(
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
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary,
                                image: avatarUrl != null
                                    ? DecorationImage(
                                        image: NetworkImage(avatarUrl),
                                        fit: BoxFit.cover,
                                      )
                                    : null,
                              ),
                              child: (avatarUrl == null && !_isLoading)
                                  ? Center(
                                      child: Text(
                                        initial,
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    )
                                  : null,
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: _isUploadingAvatar ? null : _pickAndUploadAvatar,
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.primaryDark,
                                    border: Border.all(color: AppColors.surface, width: 2),
                                  ),
                                  child: _isUploadingAvatar
                                      ? const Padding(
                                          padding: EdgeInsets.all(4),
                                          child: CircularProgressIndicator(
                                            color: AppColors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Icon(Icons.camera_alt, size: 13, color: AppColors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                displayName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              Text(
                                donorIdLabel,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              if (!_isLoading) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${_profile?.points ?? 0} points · $_earnedBadgeCount badges',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Share achievements button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _isLoading ? null : _shareAchievements,
                      icon: const Icon(Icons.ios_share, size: 18, color: AppColors.primary),
                      label: const Text(
                        'SHARE MY ACHIEVEMENTS',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Menu Items
                  Container(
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
                      children: menuItems.map((item) {
                        return InkWell(
                          onTap: () {
                            final route = item['route'] as String;
                            if (route.isNotEmpty) {
                              Navigator.pushNamed(context, route);
                            } else {
                              _comingSoon();
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  item['icon'] as IconData,
                                  size: 24,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    item['label'] as String,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 20,
                                  color: AppColors.textSecondary,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    child: const Center(
                      child: Text(
                        'DamuLink',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_showShareCard)
            Positioned(
              left: -1000,
              child: RepaintBoundary(
                key: _shareCardKey,
                child: ShareableAchievementCard(
                  icon: Icons.favorite,
                  title: displayName,
                  subtitle: '${_profile?.points ?? 0} points earned · $_earnedBadgeCount badges collected',
                  footerLabel: 'DamuLink · Connect. Donate. Save Lives.',
                ),
              ),
            ),
        ],
      ),
    );
  }
}
