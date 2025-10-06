import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'utils/constants.dart';
import 'theme/index.dart';
import 'theme/theme_extensions.dart';
import 'services/task_service.dart';
import 'services/goal_service.dart';
import 'home_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/onboarding/assessment_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/consultation/consultation_video_call_screen.dart';

void main() {
  runApp(const AyuvartaApp());
}

class AyuvartaApp extends StatelessWidget {
  const AyuvartaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskService()..initialize()),
        ChangeNotifierProvider(create: (_) => GoalService()..initialize()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        debugShowCheckedModeBanner: false,

        // Use centralized theme with all extensions
        theme: AppTheme.lightTheme.copyWith(
          extensions: [
            ModernThemeExtension.light,
            AyurvedaThemeExtension.light,
            SpacingThemeExtension.standard,
          ],
        ),

        darkTheme: AppTheme.darkTheme.copyWith(
          extensions: [
            ModernThemeExtension.dark,
            AyurvedaThemeExtension.dark,
            SpacingThemeExtension.standard,
          ],
        ),

        themeMode: ThemeMode.system, // Responds to system theme
        // Set onboarding as initial route
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (context) => const OnboardingScreen());
            case '/home':
              return MaterialPageRoute(builder: (context) => const HomeScreen());
            case '/assessment':
              return MaterialPageRoute(builder: (context) => const AssessmentScreen());
            case '/login':
              return MaterialPageRoute(builder: (context) => const LoginScreen());
            case '/video_call':
              final args = settings.arguments as Map<String, dynamic>?;
              return MaterialPageRoute(
                builder: (context) => ConsultationVideoCallScreen(
                  booking: args?['booking'],
                  meetingLink: args?['meetingLink'],
                ),
              );
            default:
              return MaterialPageRoute(builder: (context) => const OnboardingScreen());
          }
        },
      ),
    );
  }
}
