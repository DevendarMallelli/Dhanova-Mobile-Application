import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import 'dashboards/admin_dashboard.dart';
import 'dashboards/resident_dashboard.dart';
import 'dashboards/security_dashboard.dart';
import 'dashboards/facility_dashboard.dart';
import 'residents_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.currentUser;
        if (user == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final screens = _getScreensForRole(user.role);
        final bottomNavItems = _getBottomNavItemsForRole(user.role);

        return Scaffold(
          body: IndexedStack(
            index: _currentIndex,
            children: screens,
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textLight,
              backgroundColor: AppColors.surface,
              items: bottomNavItems,
            ),
          ),
        );
      },
    );
  }

  List<Widget> _getScreensForRole(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return [
          const AdminDashboard(),
          const ResidentsScreen(), // Residents screen would go here
          const AdminDashboard(), // Events screen would go here
          const AdminDashboard(), // Settings screen would go here
        ];
      case UserRole.resident:
        return [
          const ResidentDashboard(),
          const ResidentDashboard(), // Bookings screen would go here
          const ResidentDashboard(), // Notices screen would go here
          const ResidentDashboard(), // Profile screen would go here
        ];
      case UserRole.security:
        return [
          const SecurityDashboard(),
          const SecurityDashboard(), // Visitor logs would go here
          const SecurityDashboard(), // Emergency would go here
        ];
      case UserRole.facilityManager:
        return [
          const FacilityDashboard(),
          const FacilityDashboard(), // Maintenance would go here
          const FacilityDashboard(), // Bookings would go here
        ];
    }
  }

  List<BottomNavigationBarItem> _getBottomNavItemsForRole(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Residents'),
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Events'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ];
      case UserRole.resident:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notices'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ];
      case UserRole.security:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Logs'),
          BottomNavigationBarItem(icon: Icon(Icons.emergency), label: 'Emergency'),
        ];
      case UserRole.facilityManager:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Maintenance'),
          BottomNavigationBarItem(icon: Icon(Icons.room_service), label: 'Facilities'),
        ];
    }
  }
}