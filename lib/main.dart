import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/user_provider.dart';
import 'providers/resident_provider.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation.dart';
import 'screens/dashboards/admin_dashboard.dart';
import 'screens/dashboards/resident_dashboard.dart';
import 'screens/dashboards/security_dashboard.dart';
import 'screens/dashboards/facility_dashboard.dart';
import 'screens/residents_screen.dart';
import 'screens/events_screen.dart';
import 'screens/bookings_screen.dart';
import 'screens/notices_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/visitor_logs_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/maintenance_screen.dart';
import 'utils/app_colors.dart';

// ✅ Add this main() function
void main() {
  runApp(const DhanovaApp());
}

class DhanovaApp extends StatelessWidget {
  const DhanovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ResidentProvider()),
      ],
      child: MaterialApp(
        title: 'Dhanova',
        debugShowCheckedModeBanner: false,
        routes: {
          '/main': (context) => const MainNavigation(),
          '/admin': (context) => const AdminDashboard(),
          '/resident': (context) => const ResidentDashboard(),
          '/security': (context) => const SecurityDashboard(),
          '/facility': (context) => const FacilityDashboard(),
          '/residents': (context) => const ResidentsScreen(),
          '/events': (context) => const EventsScreen(),
          '/bookings': (context) => const BookingsScreen(),
          '/notices': (context) => const NoticesScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/visitor-logs': (context) => const VisitorLogsScreen(),
          '/emergency': (context) => const EmergencyScreen(),
          '/maintenance': (context) => const MaintenanceScreen(),
        },
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            secondary: AppColors.accent,
            surface: AppColors.surface,
          ),
          textTheme: GoogleFonts.poppinsTextTheme(),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textDark,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            color: AppColors.surface,
          ),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
