import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/presentation/widgets/country_list.dart';
import 'package:country/features/country_list/presentation/widgets/country_search_bar.dart';
import 'package:flutter/material.dart';

class CountryListPage extends StatelessWidget {
  const CountryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Country> mockCountries = [
      Country(
        name: 'Spain',
        population: '47.1M',
        flagUrl: 'https://flagcdn.com/w320/es.png',
      ),
      Country(
        name: 'United Kingdom',
        population: '65.2M',
        flagUrl: 'https://flagcdn.com/w320/gb.png',
      ),
      Country(
        name: 'Germany',
        population: '83.2M',
        flagUrl: 'https://flagcdn.com/w320/de.png',
      ),
      Country(
        name: 'Italy',
        population: '60.5M',
        flagUrl: 'https://flagcdn.com/w320/it.png',
      ),
      Country(
        name: 'France',
        population: '67.4M',
        flagUrl: 'https://flagcdn.com/w320/fr.png',
      ),
      Country(
        name: 'Canada',
        population: '38.0M',
        flagUrl: 'https://flagcdn.com/w320/ca.png',
      ),
      Country(
        name: 'United States',
        population: '331.0M',
        flagUrl: 'https://flagcdn.com/w320/us.png',
      ),
      Country(
        name: 'Brazil',
        population: '212.6M',
        flagUrl: 'https://flagcdn.com/w320/br.png',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Countries',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const CountrySearchBar(),
          const SizedBox(height: 8),
          Expanded(
            child: SingleChildScrollView(
              child: CountryList(countries: mockCountries),
            ),
          ),
        ],
      ),
    );
  }
}
