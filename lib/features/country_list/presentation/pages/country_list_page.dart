import 'package:country/features/country_list/presentation/bloc/country_list_bloc.dart';
import 'package:country/features/country_list/presentation/widgets/country_list.dart';
import 'package:country/features/country_list/presentation/widgets/country_search_bar.dart';
import 'package:country/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CountryListPage extends StatelessWidget {
  const CountryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CountryListBloc>()..add(GetCountriesEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Countries',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
        ),
        body: Column(
          children: [
            const CountrySearchBar(),
            const SizedBox(height: 8),
            Expanded(
              child: BlocBuilder<CountryListBloc, CountryListState>(
                builder: (context, state) {
                  if (state is CountryListLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is CountryListLoaded) {
                    final countries = state.countries;
                    // Note: Sorting state.countries directly if it's not final,
                    // otherwise creating a new list.
                    final sortedCountries = List.of(countries)
                      ..sort((a, b) => a.name.compareTo(b.name));

                    return SingleChildScrollView(
                      child: CountryList(countries: sortedCountries),
                    );
                  } else if (state is CountryListError) {
                    return Center(child: Text(state.message));
                  }
                  return const Center(child: Text('Start searching!'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
