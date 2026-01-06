import 'package:career_flow/features/application/presentation/pages/applications_page.dart';
import 'package:career_flow/features/job/presentation/pages/jobs_page.dart';
import 'package:career_flow/features/home/presentation/pages/home_page.dart';
import 'package:career_flow/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:iconsax/iconsax.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    List<Widget> pages = [
      HomePage(),
      JobsPage(),
      ApplicationsPage(),
      ProfilePage(),
    ];
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(25)),
        child: GNav(
          backgroundColor: theme.colorScheme.surface,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          activeColor: theme.colorScheme.primary,
          tabActiveBorder: Border.all(color: theme.colorScheme.primary),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          gap: 8,
          curve: Curves.easeInOut,
          duration: const Duration(milliseconds: 500),
          onTabChange: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          tabs: [
            GButton(
              icon: Iconsax.home,
              text: 'Home',
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
            GButton(
              icon: Iconsax.briefcase,
              text: 'Jobs',
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
            GButton(
              icon: Iconsax.document,
              text: 'Applications',
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
            GButton(
              icon: Iconsax.user,
              text: 'Profile',
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            ),
          ],
        ),
      ),
    );
  }
}
