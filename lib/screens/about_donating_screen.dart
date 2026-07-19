import 'package:flutter/material.dart';
import '../constants/colors.dart';

class AboutDonatingScreen extends StatelessWidget {
  const AboutDonatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.campaign_outlined, 'label': 'Blood Donation Campaigns', 'route': '/campaigns'},
      {'icon': Icons.help_outline, 'label': 'Why Donate Blood?', 'route': '/whyDonate'},
      {'icon': Icons.check_circle_outline, 'label': 'Am I Eligible?', 'route': '/eligibility'},
      {'icon': Icons.health_and_safety_outlined, 'label': 'COVID-19 and Blood Donation', 'route': ''},
      {'icon': Icons.person_outline, 'label': 'First Time Donors', 'route': '/firstTimeDonor'},
      {'icon': Icons.local_hospital_outlined, 'label': 'Donation Process', 'route': '/donationProcess'},
      {'icon': Icons.chat_bubble_outline, 'label': 'Tell Us Your Story', 'route': ''},
      {'icon': Icons.star_outline, 'label': 'Rate the App', 'route': ''},
      {'icon': Icons.gavel_outlined, 'label': 'Legal', 'route': ''},
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'About Donating Blood',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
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
                  final route = item['route'] as String;
                  return InkWell(
                    onTap: () {
                      if (route.isNotEmpty) {
                        Navigator.pushNamed(context, route);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Coming soon.')),
                        );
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
            const SizedBox(height: 24),
            // Campaign CTA card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Join a Campaign',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Know your health, know your options',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Browse active blood donation campaigns near you, join one, or — if you organize for a hospital or community group — launch a new campaign of your own.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/campaigns');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'VIEW CAMPAIGNS',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
