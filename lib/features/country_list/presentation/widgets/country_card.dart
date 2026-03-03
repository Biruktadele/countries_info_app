import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:flutter/material.dart';

class CountryCard extends StatelessWidget {
  final Country country;

  const CountryCard({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Flag Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              country.flagUrl,
              width: 80,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 80,
                height: 50,
                color: Colors.grey[300],
                child: const Icon(Icons.flag, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Country Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  country.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Population: ${country.population}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          // Favorite Icon
          IconButton(
            onPressed: () {},
            icon: Icon(
              country.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: country.isFavorite ? Colors.red : Colors.grey[700],
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
