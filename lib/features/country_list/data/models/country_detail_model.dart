import 'package:country/features/country_list/domain/entities/country.dart';

class CountryDetailModel extends CountryDetails {
  const CountryDetailModel({
    required super.name,
    required super.flag,
    required super.population,
    required super.capital,
    required super.region,
    required super.subregion,
    required super.area,
    required super.timezones,
    required super.cca2,
  });

  factory CountryDetailModel.fromJson(Map<String, dynamic> json) {
    return CountryDetailModel(
      name: json['name']['common'] as String,
      flag: json['flags']['png'] ?? json['flags']['svg'] ?? '',
      population: json['population'] as int,
      capital: (json['capital'] as List<dynamic>?)?.isNotEmpty == true
          ? json['capital'][0] as String
          : 'N/A',
      region: json['region'] as String,
      subregion: json['subregion'] ?? '',
      area: (json['area'] as num).toDouble(),
      timezones: List<String>.from(json['timezones'] ?? []),
      cca2: json['cca2'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': {'common': name},
      'flags': {'png': flag},
      'population': population,
      'capital': [capital],
      'region': region,
      'subregion': subregion,
      'area': area,
      'timezones': timezones,
    };
  }
}
