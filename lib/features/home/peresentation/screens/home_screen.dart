import 'package:flutter/material.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/custom_bottom_navigation_bar.dart';
import '../widgets/featured_doctors_section.dart';
import '../widgets/home_header_widget.dart';
import '../widgets/live_doctors_section.dart';
import '../widgets/popular_doctors_section.dart';
import '../widgets/specialties_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      bottomNavigationBar: const CustomBottomNavigationBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with SearchBar overlay
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: const [
                HomeHeaderWidget(userName: 'reham'),
                Positioned(
                  bottom: -24,
                  left: 20,
                  right: 20,
                  child: AppSearchBar(),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // 1. Live Doctors
            const LiveDoctorsSection(),
            const SizedBox(height: 20),

            // 2. Categories Grid
            const SpecialtiesSection(),
            const SizedBox(height: 24),

            // 3. Popular Doctors
            const PopularDoctorsSection(),
            const SizedBox(height: 24),

            // 4. Feature Doctors
            const FeaturedDoctorsSection(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
