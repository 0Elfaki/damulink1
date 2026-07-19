import 'package:flutter/material.dart';
import '../constants/colors.dart';

class FirstTimeDonorScreen extends StatelessWidget {
  const FirstTimeDonorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      {'icon': Icons.water_drop_outlined, 'text': 'Hydrate - Be sure to drink plenty of fluids on the day of your donation.'},
      {'icon': Icons.checkroom_outlined, 'text': 'Wear something comfortable - Wear clothing with sleeves that can easily be raised above the elbow.'},
      {'icon': Icons.restaurant_outlined, 'text': 'Maintain a healthy level of iron in your diet before donating - If possible, include iron-rich foods in your diet, especially in the weeks before your donation.'},
      {'icon': Icons.medical_services_outlined, 'text': 'Bring a list of medications you are taking - We will need to know about any prescription and/or over-the-counter medications that may be in your system.'},
      {'icon': Icons.assignment_outlined, 'text': "Bring an ID - Please bring either your donor card, driver's license or two other forms of identification."},
      {'icon': Icons.group_outlined, 'text': "Bring a friend - Bring along a friend. You'll have support, and you may both enjoy the benefits of giving blood."},
      {'icon': Icons.headphones_outlined, 'text': "Relax, listen to music, talk to other donors or read during your donation. After you're done, take time to enjoy a snack and drink in the refreshment area."},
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
          'First Time Donors',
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Donating blood is a simple thing to do, but it can make a big difference in the lives of others.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.white,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'The donation process takes about an hour. The need is constant. The gratification is instant.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'The Donation Process Demystified',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...tips.map((tip) {
              return _buildTipCard(
                icon: tip['icon'] as IconData,
                text: tip['text'] as String,
              );
            }),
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
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildRelatedLink(context, 'The donation process', '/donationProcess'),
                  _buildRelatedLink(context, 'Getting over the fear of needles', ''),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedLink(BuildContext context, String title, String route) {
    return InkWell(
      onTap: () {
        if (route.isNotEmpty) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Padding(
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
      ),
    );
  }
}
