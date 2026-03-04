import 'package:country/features/country_list/domain/entities/country.dart';

class CountrySummaryModel extends CountrySummary {
  const CountrySummaryModel({
    required super.name,
    required super.flag,
    required super.population,
    required super.cca2,
  });

  factory CountrySummaryModel.fromJson(Map<String, dynamic> json) {
    return CountrySummaryModel(
      name: json['name']['common'] as String,
      flag: json['flags']['png'] ?? json['flags']['svg'] ?? '',
      population: json['population'] as int,
      cca2: json['cca2'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': {'common': name},
      'flags': {'png': flag},
      'population': population,
      'cca2': cca2,
    };
  }
}
