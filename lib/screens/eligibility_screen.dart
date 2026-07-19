import 'package:flutter/material.dart';
import '../constants/colors.dart';

class EligibilityScreen extends StatelessWidget {
  const EligibilityScreen({super.key});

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
          'Eligibility',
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
              'To ensure the safety of both donors and recipients, all volunteer blood donors must be evaluated to determine their eligibility to give blood.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightAmber,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'The final determination will be made on the day of donation at the blood drive or blood donation center.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.warningText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildRequirementCard(
              number: '1',
              title: 'Must not have given too recently',
              details: const [
                'Whole blood: Every 56 days, up to 6 times/year',
                'Platelets: Every 7 days, up to 24 times/year',
                'Plasma: Every 28 days, up to 13 times/year',
                'Power Red: Every 112 days, up to 3 times/year',
              ],
            ),
            const SizedBox(height: 12),
            _buildRequirementCard(
              number: '2',
              title: 'Be in good general health and feeling well',
              details: const [
                'Healthy means that you feel well and can perform normal activities.',
                'If you have a chronic condition such as diabetes, healthy means that you are being treated and the condition is under control.',
              ],
            ),
            const SizedBox(height: 12),
            _buildRequirementCard(
              number: '3',
              title: 'Be at least 17 years old in most states',
              details: const [
                'If allowed by state law, 16 year olds may give with parental consent.',
              ],
            ),
            const SizedBox(height: 12),
            _buildRequirementCard(
              number: '4',
              title: 'Weigh at least 110 pounds',
              details: const [
                'Additional weight requirements apply for donors 18 years old and younger and all high school donors.',
              ],
            ),
            const SizedBox(height: 12),
            _buildRequirementCard(
              number: '5',
              title: 'Additional requirements for Power Red donors:',
              details: const [
                'Males:',
                "  • Be healthy and feeling well",
                '  • Be at least 17 years old in most states',
                '  • Be at least 5\'1"',
                '  • Weigh at least 130 pounds',
                '',
                'Females:',
                "  • Be healthy and feeling well",
                '  • Be at least 17 years old in most states',
                '  • Be at least 5\'3"',
                '  • Weigh at least 150 pounds',
              ],
            ),
            const SizedBox(height: 12),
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
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Center(
                          child: Text(
                            '6',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Men Who Have Had Sex With Men (MSM)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "On Aug. 7, 2023, the American Red Cross implemented the FDA's updated final guidance regarding an individual donor assessment for all blood donors regardless of gender or sexual orientation. This change eliminated previous FDA eligibility criteria based on sexual orientation, which restricted sexually active gay and bisexual men from giving blood.",
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightPink,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'For the purposes of blood donation gender is self-identified and self-reported.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'LEARN MORE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Eligibility Categories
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
                    'Eligibility Criteria by Topic',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTopicItem(context, 'Medications and vaccinations', '/medications'),
                  _buildTopicItem(context, 'General health considerations', '/generalHealth'),
                  _buildTopicItem(context, 'Medical conditions', '/medicalConditions'),
                  _buildTopicItem(context, 'Medical treatments', ''),
                  _buildTopicItem(context, 'Lifestyle and life events', ''),
                  _buildTopicItem(context, 'Sexually transmitted diseases', ''),
                  _buildTopicItem(context, 'Travel outside the USA', ''),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementCard({
    required String number,
    required String title,
    required List<String> details,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    number,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
          ...details.map((detail) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                detail,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopicItem(BuildContext context, String title, String route) {
    return InkWell(
      onTap: () {
        if (route.isNotEmpty) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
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
