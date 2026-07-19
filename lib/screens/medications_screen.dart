import 'package:flutter/material.dart';
import '../constants/colors.dart';

class MedicationsScreen extends StatelessWidget {
  const MedicationsScreen({super.key});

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
          'Medications & Vaccinations',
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
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'In almost all cases, medications will not disqualify you as a blood donor. Your eligibility will be based on the reason that the medication was prescribed. As long as the condition is under control and you are healthy, blood donation is usually permitted.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.successText,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Medications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border),
              ),
              child: const Text(
                'Over-the-counter oral homeopathic medications, herbal remedies, and nutritional supplements are acceptable.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            _buildMedicationSection(
              title: 'Antibiotics',
              items: const [
                '1. A donor with an acute infection should not donate. The reason for antibiotic use must be evaluated to determine if the donor has a bacterial infection that could be transmissible by blood.',
                '2. Acceptable after finishing oral antibiotics for an infection (bacterial or viral) as long as completely recovered. May have taken last pill on the date of donation.',
                '3. Antibiotic by injection for an infection acceptable 10 days after last injection.',
                '4. Acceptable if you are taking antibiotics to prevent an infection for: Acne, Chronic prostatitis, Peptic ulcer disease, Periodontal disease, Pre-dental work, Rosacea, Ulcerative colitis, After a splenectomy, Valvular heart disease.',
                '5. If you have a temperature above 99.5 F, you may not donate.',
              ],
            ),
            const SizedBox(height: 12),
            _buildMedicationSection(
              title: 'Birth Control',
              items: const [
                'Individuals on oral contraceptives or using other forms of birth control are eligible to donate.',
              ],
            ),
            const SizedBox(height: 12),
            _buildMedicationSection(
              title: 'Immunization, Vaccination',
              items: const [
                '1. Acceptable if you were vaccinated for influenza, RSV, pneumonia, tetanus or meningitis, providing you are symptom-free and fever-free. Includes the Tdap vaccine.',
                '2. Acceptable if you received an HPV vaccine (example, Gardasil).',
                '3. Acceptable if you were vaccinated with the shingles vaccine, providing you are symptom-free and fever-free.',
                '4. Wait four weeks after immunizations for German Measles (Rubella), MMR (Measles, Mumps and Rubella), Chicken Pox and the live shingles vaccine.',
                '5. Wait two weeks after immunizations for Red Measles, Mumps, Polio (by mouth), and Yellow Fever vaccine.',
                '6. Wait 21 days after immunization for hepatitis B as long as you are not given the immunization for exposure to hepatitis B.',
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
                  const Text(
                    'Smallpox/Monkeypox Vaccine',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'There are two types of Smallpox/Monkeypox vaccines so you must know the name of the vaccine to determine if you may be eligible to donate. If you do not know the name of the vaccine you received, you must wait 8 weeks to donate as a precaution.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildSubItem('ACAM2000 vaccine:', 'This is an older vaccine which is administered in a single dose by inoculation (pricking the skin surface several times with a needle).'),
                  _buildSubItem('Jynneos vaccine:', 'This is a new vaccine that is administered in 2 doses (shots) given 4 weeks apart.'),
                  const SizedBox(height: 8),
                  _buildSubItem('COVID-19 vaccine and booster:', 'Acceptable if you were vaccinated with a non-replicating, inactivated, or RNA-based COVID-19 vaccine.'),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Donors with diabetes who take any kind of insulin are eligible to donate as long as their diabetes is well controlled.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.successText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildMedicationSection({
    required String title,
    required List<String> items,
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ...items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                item,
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

  Widget _buildSubItem(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
                children: [
                  TextSpan(
                    text: title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextSpan(text: ' $description'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
