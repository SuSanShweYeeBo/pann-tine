import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/course_header.dart';
import '../widgets/interest_section.dart';
import '../widgets/recommended_section.dart';
import '../widgets/streak_indicator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          const Sidebar(),
          // Main content
          Expanded(
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      CourseHeader(),
                      SizedBox(height: 60),
                      InterestSection(),
                      SizedBox(height: 60),
                      RecommendedSection(),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
                // Streak indicator at bottom left
                const Positioned(
                  left: 20,
                  bottom: 20,
                  child: StreakIndicator(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
