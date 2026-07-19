import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/profile.dart';
import '../models/blood_request.dart';
import '../services/profile_repository.dart';
import '../services/blood_request_repository.dart';
import '../services/notification_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _profileRepository = ProfileRepository();
  final _bloodRequestRepository = BloodRequestRepository();
  final _notificationRepository = NotificationRepository();

  Profile? _profile;
  BloodRequest? _urgentRequest;
  int _unreadCount = 0;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final results = await Future.wait([
      _profileRepository.getCurrentProfile(),
      _bloodRequestRepository.getMostUrgentOpenRequest(),
      _notificationRepository.getUnreadCount(),
    ]);
    if (mounted) {
      setState(() {
        _profile = results[0] as Profile?;
        _urgentRequest = results[1] as BloodRequest?;
        _unreadCount = results[2] as int;
      });
    }
  }

  Color _urgencyColor(String level) {
    switch (level) {
      case 'Emergency':
        return AppColors.critical;
      case 'Urgent':
        return AppColors.warning;
      default:
        return AppColors.success;
    }
  }

  @override
  Widget build(BuildContext context) {
    final firstName = _profile?.fullName.isNotEmpty == true
        ? _profile!.fullName.split(' ').first
        : 'there';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadAll,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, $firstName',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Text(
                          'Ready to save a life?',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            IconButton(
                              onPressed: () async {
                                await Navigator.pushNamed(context, '/notifications');
                                _loadAll();
                              },
                              icon: const Icon(
                                Icons.notifications_outlined,
                                size: 24,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            if (_unreadCount > 0)
                              Positioned(
                                right: 6,
                                top: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: const BoxDecoration(
                                    color: AppColors.critical,
                                    shape: BoxShape.circle,
                                  ),
                                  constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                                  child: Text(
                                    _unreadCount > 9 ? '9+' : '$_unreadCount',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 9, color: AppColors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/rewards');
                          },
                          icon: const Icon(
                            Icons.card_giftcard,
                            size: 24,
                            color: AppColors.primary,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/settings');
                          },
                          icon: const Icon(
                            Icons.settings_outlined,
                            size: 24,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Emergency Banner — real data from blood_requests
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.warning_amber_rounded, color: AppColors.white),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _urgentRequest != null
                                  ? '${_urgentRequest!.urgency.toUpperCase()} REQUEST NEARBY'
                                  : 'EMERGENCY NEED FOR BLOOD DONORS',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _urgentRequest != null
                            ? '${_urgentRequest!.bloodType} blood needed'
                                '${_urgentRequest!.hospital.isNotEmpty ? ' at ${_urgentRequest!.hospital}' : ''}'
                            : 'Come to give this month and help keep the blood supply strong for patients who need it.',
                        style: const TextStyle(fontSize: 14, color: AppColors.white),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              if (_urgentRequest != null) {
                                Navigator.pushNamed(context, '/requestDetail',
                                    arguments: {'requestId': _urgentRequest!.id});
                              } else {
                                Navigator.pushNamed(context, '/schedule');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            child: Text(
                              _urgentRequest != null ? 'VIEW REQUEST' : 'SCHEDULE NOW',
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                          ),
                          const SizedBox(width: 8),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/urgentRequests');
                            },
                            child: const Text(
                              'See all requests',
                              style: TextStyle(color: AppColors.white, decoration: TextDecoration.underline),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Make Your First Donation
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Make your first donation',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Each donation can help save more than one life. Every 2 seconds someone needs blood.',
                        style: TextStyle(fontSize: 14, color: AppColors.textSecondary, height: 1.5),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/schedule');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text(
                            'SCHEDULE NEW APPOINTMENT',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Rewards Card
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, '/rewards');
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.rewardsBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.lightPink),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.card_giftcard, color: AppColors.primary, size: 24),
                            const SizedBox(width: 10),
                            const Text(
                              'DAMULINK REWARDS',
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Padding(
                          padding: EdgeInsets.only(left: 34),
                          child: Text(
                            'Give Life. Earn Points. Get Rewarded.',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.only(left: 34),
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/rewards');
                            },
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.primary),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            ),
                            child: const Text(
                              'LEARN MORE',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Grid Menu
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.3,
                  children: [
                    _buildGridItem(context, Icons.bloodtype, 'Request Blood', '/requestBlood', AppColors.critical),
                    _buildGridItem(context, Icons.volunteer_activism, 'Appreciate', '/appreciate', AppColors.secondary),
                    _buildGridItem(context, Icons.calendar_month, 'Schedule New Appointment', '/schedule', AppColors.primary),
                    _buildGridItem(context, Icons.map, 'Blood Journey', '/bloodJourney', AppColors.primaryDark),
                    _buildGridItem(context, Icons.history, 'Donation History', '/donationHistory', AppColors.warningText),
                    _buildGridItem(context, Icons.info, 'About Donating Blood', '/aboutDonating', AppColors.successText),
                  ],
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(
    BuildContext context,
    IconData icon,
    String label,
    String route,
    Color color,
  ) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(16),
      elevation: 3,
      shadowColor: color.withOpacity(0.4),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 26, color: AppColors.white),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
