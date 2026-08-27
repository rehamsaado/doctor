import 'package:flutter/material.dart';

class FeaturedDoctorsSection extends StatelessWidget {
  final VoidCallback? onSeeAllTap;

  const FeaturedDoctorsSection({
    super.key,
    this.onSeeAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Headline
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Feature Doctor',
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

        // Featured Doctors List
        SizedBox(
          height: 170,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            scrollDirection: Axis.horizontal,
            children: const [
              _FeaturedDoctorCard(
                name: 'Dr. Crick',
                rating: 3.7,
                price: '25.00',
                isFavorite: false,
                imagePath: 'assets/images/dr_blessing.png',
              ),
              SizedBox(width: 12),
              _FeaturedDoctorCard(
                name: 'Dr. Strain',
                rating: 3.0,
                price: '22.00',
                isFavorite: true,
                imagePath: 'assets/images/dr_fillerup.png',
              ),
              SizedBox(width: 12),
              _FeaturedDoctorCard(
                name: 'Dr. Lachinet',
                rating: 2.9,
                price: '29.00',
                isFavorite: false,
                imagePath: 'assets/images/dr_blessing.png',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeaturedDoctorCard extends StatelessWidget {
  final String name;
  final double rating;
  final String price;
  final bool isFavorite;
  final String imagePath;

  const _FeaturedDoctorCard({
    required this.name,
    required this.rating,
    required this.price,
    required this.isFavorite,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final bool isNetwork = imagePath.startsWith('http');

    return Container(
      width: 130,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                size: 16,
                color: isFavorite ? Colors.red : Colors.grey.shade400,
              ),
              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 14,
                    color: Color(0xFFFFC107),
                  ),
                  const SizedBox(width: 2),
                  Text(
                    rating.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),


          ClipOval(
            child: isNetwork
                ? Image.network(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
            )
                : Image.asset(
              imagePath,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
            ),
          ),
          const SizedBox(height: 10),

          // Doctor Name
          Text(
            name,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Price / hours Text
          RichText(
            text: TextSpan(
              children: [
                const TextSpan(
                  text: '\$',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00C853),
                  ),
                ),
                TextSpan(
                  text: ' $price',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                TextSpan(
                  text: '/ hours',
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 60,
      height: 60,
      color: Colors.grey.shade200,
      child: const Icon(Icons.person, color: Colors.grey, size: 30),
    );
  }
}