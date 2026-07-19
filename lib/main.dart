import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/colors.dart';
import 'services/supabase_service.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/permissions_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/badges_screen.dart';
import 'screens/impact_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/blood_journey_screen.dart';
import 'screens/donation_history_screen.dart';
import 'screens/about_donating_screen.dart';
import 'screens/campaigns_screen.dart';
import 'screens/why_donate_screen.dart';
import 'screens/donation_process_screen.dart';
import 'screens/first_time_donor_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/medications_screen.dart';
import 'screens/general_health_screen.dart';
import 'screens/medical_conditions_screen.dart';
import 'screens/eligibility_screen.dart';
import 'screens/teams_screen.dart';
import 'screens/my_team_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/reward_detail_screen.dart';
import 'screens/how_it_works_screen.dart';
import 'screens/request_blood_screen.dart';
import 'screens/request_confirmed_screen.dart';
import 'screens/urgent_requests_screen.dart';
import 'screens/request_detail_screen.dart';
import 'screens/appreciate_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/notification_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(const DamuLinkApp());
}

class DamuLinkApp extends StatelessWidget {
  const DamuLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DamuLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: GoogleFonts.poppins().fontFamily,
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.gray,
          type: BottomNavigationBarType.fixed,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/permissions': (context) => const PermissionsScreen(),
        '/home': (context) => const MainScreen(),
        '/schedule': (context) => const ScheduleScreen(),
        '/bloodJourney': (context) => const BloodJourneyScreen(),
        '/donationHistory': (context) => const DonationHistoryScreen(),
        '/aboutDonating': (context) => const AboutDonatingScreen(),
        '/campaigns': (context) => const CampaignsScreen(),
        '/whyDonate': (context) => const WhyDonateScreen(),
        '/donationProcess': (context) => const DonationProcessScreen(),
        '/firstTimeDonor': (context) => const FirstTimeDonorScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/medications': (context) => const MedicationsScreen(),
        '/generalHealth': (context) => const GeneralHealthScreen(),
        '/medicalConditions': (context) => const MedicalConditionsScreen(),
        '/eligibility': (context) => const EligibilityScreen(),
        '/teams': (context) => const TeamsScreen(),
        '/myTeam': (context) => const MyTeamScreen(),
        '/rewards': (context) => const RewardsScreen(),
        '/rewardDetail': (context) => const RewardDetailScreen(),
        '/howItWorks': (context) => const HowItWorksScreen(),
        '/requestBlood': (context) => const RequestBloodScreen(),
        '/requestConfirmed': (context) => const RequestConfirmedScreen(),
        '/urgentRequests': (context) => const UrgentRequestsScreen(),
        '/requestDetail': (context) => const RequestDetailScreen(),
        '/appreciate': (context) => const AppreciateScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/notificationDetail': (context) => const NotificationDetailScreen(),
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    BadgesScreen(),
    ImpactScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events_outlined),
            activeIcon: Icon(Icons.emoji_events),
            label: 'Badges',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Impact',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
