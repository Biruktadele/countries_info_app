import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/presentation/widgets/country_card.dart';
import 'package:flutter/material.dart';

class CountryList extends StatelessWidget {
  final List<CountrySummary> countries;

  const CountryList({super.key, required this.countries});

  @override
  Widget build(BuildContext context) {
    if (countries.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('No countries found.'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: countries.length,
      itemBuilder: (context, index) {
        return CountryCard(country: countries[index]);
      },
    );
  }
}
