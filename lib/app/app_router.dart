import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/devices/presentation/device_details_screen.dart';
import '../features/devices/presentation/devices_screen.dart';
import '../features/notifications/presentation/notifications_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/recovery/presentation/recovery_screen.dart';
import '../features/settings/presentation/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/devices', builder: (context, state) => const DevicesScreen()),
    GoRoute(path: '/devices/:id', builder: (context, state) => DeviceDetailsScreen(deviceId: state.pathParameters['id']!)),
    GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
    GoRoute(path: '/recovery', builder: (context, state) => const RecoveryScreen()),
  ],
);

class ShellWithBottomNav extends StatefulWidget {
  const ShellWithBottomNav({super.key, required this.child});

  final Widget child;

  @override
  State<ShellWithBottomNav> createState() => _ShellWithBottomNavState();
}

class _ShellWithBottomNavState extends State<ShellWithBottomNav> {
  int currentIndex = 0;

  static const tabs = ['/dashboard', '/devices', '/notifications', '/profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
          context.go(tabs[index]);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Dashibodi'),
          NavigationDestination(icon: Icon(Icons.phone_android), label: 'Vifaa'),
          NavigationDestination(icon: Icon(Icons.notifications_outlined), label: 'Arifa'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Wasifu'),
        ],
      ),
    );
  }
}
