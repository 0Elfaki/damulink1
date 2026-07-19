import 'package:flutter/material.dart';
import '../constants/colors.dart';

class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'How It Works',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Steps
              _buildStep(
                number: '1',
                title: 'Give Life',
                description: 'Donate blood and save lives',
                icon: Icons.bloodtype,
              ),
              const SizedBox(height: 30),
              _buildStep(
                number: '2',
                title: 'Earn Points',
                description: 'Earn at least 100 points each time you donate',
                icon: Icons.star,
              ),
              const SizedBox(height: 30),
              _buildStep(
                number: '3',
                title: 'Get Rewarded',
                description: 'Redeem points for exclusive rewards',
                icon: Icons.card_giftcard,
              ),
              const SizedBox(height: 40),
              // Description
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Our Blood Donor Rewards program was made for generous donors like you! Earn at least 100 points each time you come to donate blood, up to 6 times within a 365-day period. You\'ll even earn points for AB Elite plasma and platelet donations! Earn enough points and redeem up to ten (10) e-gift cards throughout the year or save up for one (1) exclusive American Red Cross merchandise item when the store opens January 2027. Points are set to expire the last day of the month in the following year from which they are earned. Everyone who comes to donate will earn points, but you\'ll only be able to redeem rewards if you have a RedCrossBlood.org account or a Blood Donor App profile.¹',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.8,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '¹ Terms and conditions apply.',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep({
    required String number,
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
