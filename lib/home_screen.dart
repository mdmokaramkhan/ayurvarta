import 'package:flutter/material.dart';
import 'screens/user/user_dashboard.dart';
import 'screens/user/assessment_screen.dart';
import 'screens/user/diet_screen.dart';
import 'screens/user/wellness_screen.dart';
import 'screens/practitioner/practitioner_dashboard.dart';
import 'screens/practitioner/patients_screen.dart';
import 'screens/practitioner/analytics_screen.dart';
import 'screens/common/profile_screen.dart';

enum UserType { user, practitioner }

class HomeScreen extends StatefulWidget {
  final UserType userType;

  const HomeScreen({super.key, this.userType = UserType.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  List<_NavigationItem> get _navigationItems {
    if (widget.userType == UserType.practitioner) {
      return [
        _NavigationItem(
          icon: Icons.dashboard,
          selectedIcon: Icons.dashboard,
          label: 'Dashboard',
        ),
        _NavigationItem(
          icon: Icons.people,
          selectedIcon: Icons.people,
          label: 'Patients',
        ),
        _NavigationItem(
          icon: Icons.restaurant_menu,
          selectedIcon: Icons.restaurant_menu,
          label: 'Diet Plans',
        ),
        _NavigationItem(
          icon: Icons.analytics,
          selectedIcon: Icons.analytics,
          label: 'Analytics',
        ),
        _NavigationItem(
          icon: Icons.person,
          selectedIcon: Icons.person,
          label: 'Profile',
        ),
      ];
    } else {
      return [
        _NavigationItem(
          icon: Icons.home,
          selectedIcon: Icons.home,
          label: 'Home',
        ),
        _NavigationItem(
          icon: Icons.quiz,
          selectedIcon: Icons.quiz,
          label: 'Assessment',
        ),
        _NavigationItem(
          icon: Icons.restaurant_menu,
          selectedIcon: Icons.restaurant_menu,
          label: 'Diet',
        ),
        _NavigationItem(
          icon: Icons.health_and_safety,
          selectedIcon: Icons.health_and_safety,
          label: 'Wellness',
        ),
        _NavigationItem(
          icon: Icons.person,
          selectedIcon: Icons.person,
          label: 'Profile',
        ),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBody() {
    if (widget.userType == UserType.practitioner) {
      switch (_selectedIndex) {
        case 0:
          return const PractitionerDashboard();
        case 1:
          return const PractitionerPatientsScreen();
        case 2:
          return const PractitionerPatientsScreen(); // TODO: Create diet charts screen
        case 3:
          return const PractitionerAnalyticsScreen();
        case 4:
          return const ProfileScreen(isPractitioner: true);
        default:
          return const PractitionerDashboard();
      }
    } else {
      switch (_selectedIndex) {
        case 0:
          return const UserDashboard();
        case 1:
          return const UserAssessmentScreen();
        case 2:
          return const UserDietScreen();
        case 3:
          return const UserWellnessScreen();
        case 4:
          return const ProfileScreen();
        default:
          return const UserDashboard();
      }
    }
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      items: _navigationItems
          .map(
            (item) => BottomNavigationBarItem(
              icon: Icon(item.icon),
              activeIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
          )
          .toList(),
    );
  }
}

class _NavigationItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const _NavigationItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}
