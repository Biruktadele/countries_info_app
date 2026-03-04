import 'package:country/core/database/database_helper.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/presentation/pages/country_details_page.dart';
import 'package:flutter/material.dart';

class CountryCard extends StatefulWidget {
  final CountrySummary country;

  const CountryCard({super.key, required this.country});

  @override
  State<CountryCard> createState() => _CountryCardState();
}

class _CountryCardState extends State<CountryCard> {
  bool _isFavorite = false;
  final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    final status = await _dbHelper.isFavorite(widget.country.cca2);
    if (mounted) {
      setState(() {
        _isFavorite = status;
      });
    }
  }

  String _formatPopulation(int population) {
    if (population >= 1000000) {
      return '${(population / 1000000).toStringAsFixed(1)}M';
    } else if (population >= 1000) {
      return '${(population / 1000).toStringAsFixed(1)}K';
    }
    return population.toString();
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await _dbHelper.deleteFavorite(widget.country.cca2);
    } else {
      await _dbHelper.insertFavorite({
        'cca2': widget.country.cca2,
        'name': widget.country.name,
        'flag': widget.country.flag,
        'population': widget.country.population,
        // Other fields will be null if favorited from list
      });
    }
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CountryDetailsPage(
                cca2: widget.country.cca2,
                name: widget.country.name,
              ),
            ),
          ).then((_) => _checkFavoriteStatus()); // Refresh on back
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Flag Image
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.country.flag,
                  width: 75,
                  height: 48,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      width: 75,
                      height: 48,
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      child: const Center(
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 75,
                    height: 48,
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    child: Icon(
                      Icons.flag,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Country Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.country.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Population: ${_formatPopulation(widget.country.population)}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            // Favorite Button instead of Chevron
            IconButton(
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite
                    ? Colors.red
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                size: 24,
              ),
              onPressed: _toggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}
