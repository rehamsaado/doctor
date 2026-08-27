
import 'package:flutter/material.dart';

class PopularDoctorsSection extends StatelessWidget {
  final VoidCallback? onSeeAllTap;

  const PopularDoctorsSection({
    super.key,
    this.onSeeAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Headline (Popular Doctor + See all)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Doctor',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF333333),
                ),
              ),
              GestureDetector(
                onTap: onSeeAllTap,
                child: Row(
                  children: const [
                    Text(
                      'See all',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Doctors List
        SizedBox(
          height: 240,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            scrollDirection: Axis.horizontal,
            children: const [
              _PopularDoctorCard(
                name: 'Dr. Fillerup Grab',
                specialty: 'Medicine Specialist',
                rating: 4,
                imagePath: 'assets/images/dr_fillerup.png',
              ),
              SizedBox(width: 16),
              _PopularDoctorCard(
                name: 'Dr. Blessing',
                specialty: 'Dentist Specialist',
                rating: 4,
                imagePath: 'assets/images/dr_blessing.png',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PopularDoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final int rating;
  final String imagePath;

  const _PopularDoctorCard({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Doctor Image Container (Rectangle 508)
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              imagePath,
              height: 140,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 140,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.person, color: Colors.grey, size: 40),
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          Text(
            name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          Text(
            specialty,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade500,
            ),
            maxLines: 1,
          ),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
                  (index) => Icon(
                Icons.star_rounded,
                size: 16,
                color: index < rating ? const Color(0xFFFFC107) : Colors.grey.shade300,
              ),
            ),
          ),
        ],
      ),
    );
  }
}