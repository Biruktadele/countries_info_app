import 'dart:async';
import 'package:flutter/material.dart';
import 'package:country/core/database/database_helper.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/presentation/widgets/country_list.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<CountrySummary> _favorites = [];
  bool _isLoading = true;
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    // Listen for changes and refresh
    _subscription = DatabaseHelper().favoritesStream.listen((_) {
      _loadFavorites();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Future<void> _loadFavorites() async {
    final dbHelper = DatabaseHelper();
    final data = await dbHelper.queryAllFavorites();
    if (mounted) {
      setState(() {
        _favorites = data
            .map(
              (item) => CountrySummary(
                name: item['name'],
                flag: item['flag'],
                population: item['population'],
                cca2: item['cca2'],
              ),
            )
            .toList();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorites',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
          ? const Center(child: Text('No favorites yet.'))
          : SingleChildScrollView(child: CountryList(countries: _favorites)),
    );
  }
}
