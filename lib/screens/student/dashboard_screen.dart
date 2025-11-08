import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_card.dart';

/// Simple student dashboard with quick actions.
class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final theme = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            icon: Icon(theme.isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: () => theme.toggle(),
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await context.read<AuthProvider>().signOut();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.studentLogin,
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: AppSizes.screenPadding,
        child: ListView(
          children: [
            Text(
              'Hello, ${user?.name ?? 'Student'} 👋',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Manage your outpasses quickly using the shortcuts below.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            AppCard(
              icon: Icons.add_circle_outline,
              title: 'Apply for Outpass',
              onTap: () => Navigator.pushNamed(context, AppRoutes.applyOutpass),
            ),
            AppCard(
              icon: Icons.assignment_turned_in_outlined,
              title: 'View Outpass Status',
              onTap: () => Navigator.pushNamed(context, AppRoutes.outpassStatus),
            ),
            AppCard(
              icon: Icons.person_outline,
              title: 'Profile',
              onTap: () => Navigator.pushNamed(context, AppRoutes.studentProfile),
            ),
          ],
        ),
      ),
    );
  }
}

