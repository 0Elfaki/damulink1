import 'package:flutter/material.dart';
import '../constants/colors.dart';

class DonationProcessScreen extends StatelessWidget {
  const DonationProcessScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Donation Process',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'The donation process can be broken down into four easy steps to saving lives.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            _buildStepCard(
              stepNumber: '1',
              title: 'Registration',
              description: 'Our staff or volunteers will sign you in and go over basic eligibility and donation information.\n\nYou will read information about donating blood, and will be asked to show a donor card, driver\'s license or other form(s) of ID.',
              icon: Icons.assignment_outlined,
            ),
            const SizedBox(height: 16),
            _buildStepCard(
              stepNumber: '2',
              title: 'Health History & Mini-Physical',
              description: 'You will answer some questions during a private and confidential interview about your health history and places you have traveled.\n\nWe will check your temperature, pulse, blood pressure and hemoglobin level present in a sample of blood.',
              icon: Icons.health_and_safety_outlined,
            ),
            const SizedBox(height: 16),
            _buildStepCard(
              stepNumber: '3',
              title: 'The Donation',
              description: '1. We will cleanse an area on your arm and insert a brand new, sterile needle for the blood draw. This feels like a quick pinch and is over in seconds.\n\n2. The actual donation (whole blood) takes about 8-10 minutes, during which you will be seated comfortably. Certain donation types, such as platelets, plasma and Power Red, can take up to two hours.\n\n3. When approximately a pint of blood has been collected, the donation is complete, and a staff person will place a bandage on your arm.',
              icon: Icons.medical_services_outlined,
            ),
            const SizedBox(height: 16),
            _buildStepCard(
              stepNumber: '4',
              title: 'Refreshments',
              description: 'After donating, you should have a snack and something to drink in the refreshments area.\n\nAfter relaxing for 10-15 minutes, you can return to normal daily activities.',
              icon: Icons.restaurant_outlined,
            ),
            const SizedBox(height: 24),
            // FAQ Section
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'FAQ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildFaqItem(
                    'When will my blood replenish?',
                    'Your body replaces the blood volume within 48 hours. Red blood cells take about 4-6 weeks to fully replenish.',
                  ),
                  const Divider(),
                  _buildFaqItem(
                    'Why so many personal questions?',
                    'The questions are asked to ensure the safety of both donors and recipients.',
                  ),
                  const Divider(),
                  _buildFaqItem(
                    'Will it hurt when you insert the needle?',
                    'You may feel a quick pinch, but it is over in seconds.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Related Links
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Related Links',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildRelatedLink('After you give blood'),
                  _buildRelatedLink('What happens to donated blood'),
                  _buildRelatedLink('Tips for a successful donation'),
                  _buildRelatedLink('Types of donations'),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStepCard({
    required String stepNumber,
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                stepNumber,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      icon,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  question,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            answer,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedLink(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(
            Icons.chevron_right,
            size: 16,
            color: AppColors.primary,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
