import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/domain/repositories/country_repository.dart';
import 'package:dartz/dartz.dart';

class SearchCountries {
  final CountryRepository repository;

  SearchCountries(this.repository);

  Future<Either<Failure, List<CountrySummary>>> call(String query) async {
    return await repository.searchCountries(query);
  }
}
