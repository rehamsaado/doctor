import 'package:flutter/material.dart';

class SpecialtiesSection extends StatelessWidget {
  const SpecialtiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {
        'icon': Icons.medical_services_rounded, // Dental / Tooth
        'gradient': const [Color(0xFF536DFE), Color(0xFF3F51B5)],
      },
      {
        'icon': Icons.favorite_rounded, // Cardiology / Heart
        'gradient': const [Color(0xFF00E676), Color(0xFF00B0FF)],
      },
      {
        'icon': Icons.remove_red_eye_rounded, // Ophthalmology / Eye
        'gradient': const [Color(0xFFFFB74D), Color(0xFFFF9800)],
      },
      {
        'icon': Icons.accessibility_new_rounded, // Body / General
        'gradient': const [Color(0xFFFF5252), Color(0xFFFF1744)],
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.map((item) {
          return Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: item['gradient'] as List<Color>,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: (item['gradient'] as List<Color>)[0].withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              item['icon'] as IconData,
              color: Colors.white,
              size: 36,
            ),
          );
        }).toList(),
      ),
    );
  }
}