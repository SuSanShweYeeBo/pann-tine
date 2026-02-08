import 'package:flutter/material.dart';

class RecommendedSection extends StatelessWidget {
  const RecommendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended for You',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D2D2D),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: const [
            Expanded(
              child: CourseCard(
                title: 'Strategic\nManagement',
                subtitle: 'Explore modules',
                rating: '4.1',
                backgroundColor: Color(0xFF2D2D2D),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: CourseCard(
                title: 'Advanced Kanji',
                subtitle: 'Explore modules',
                rating: '4.9',
                backgroundColor: Color(0xFF1B5E4F),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: CourseCard(
                title: 'Modern UI\nDesign',
                subtitle: 'Explore modules',
                rating: '4.7',
                backgroundColor: Color(0xFF8B3A1E),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String rating;
  final Color backgroundColor;

  const CourseCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.rating,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Rating badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 14, color: Color(0xFFFF6B35)),
                const SizedBox(width: 4),
                Text(
                  rating,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D2D2D),
                  ),
                ),
              ],
            ),
          ),
          // Title and subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Text(
                    'Explore modules',
                    style: TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward, size: 14, color: Colors.white70),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
