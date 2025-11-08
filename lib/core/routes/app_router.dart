import 'package:flutter/material.dart';

/// Student screens
import '../../screens/student/login_screen.dart';
import '../../screens/student/dashboard_screen.dart';
import '../../screens/student/apply_outpass_screen.dart';
import '../../screens/student/outpass_status_screen.dart';
import '../../screens/student/profile_screen.dart';

/// Warden screens
import '../../screens/warden/login_screen.dart';
import '../../screens/warden/dashboard_screen.dart';
import '../../screens/warden/outpass_detail_screen.dart';

/// Splash
import '../../screens/splash_screen.dart';

import 'app_routes.dart';

/// Generates pages for named routes.
class AppRouter {
  AppRouter._();

  static const String initialRoute = AppRoutes.splash;

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _material(const SplashScreen());
      case AppRoutes.studentLogin:
        return _material(const StudentLoginScreen());
      case AppRoutes.studentDashboard:
        return _material(const StudentDashboardScreen());
      case AppRoutes.applyOutpass:
        return _material(const ApplyOutpassScreen());
      case AppRoutes.outpassStatus:
        return _material(const OutpassStatusScreen());
      case AppRoutes.studentProfile:
        return _material(const ProfileScreen());

      case AppRoutes.wardenLogin:
        return _material(const WardenLoginScreen());
      case AppRoutes.wardenDashboard:
        return _material(const WardenDashboardScreen());
      case AppRoutes.wardenOutpassDetail:
        return _material(const WardenOutpassDetailScreen());

      default:
        return _material(
          Scaffold(
            body: Center(child: Text('Route not found: ${settings.name}')),
          ),
        );
    }
  }

  static MaterialPageRoute _material(Widget child) =>
      MaterialPageRoute(builder: (_) => child);
}
