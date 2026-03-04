import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:dartz/dartz.dart';

abstract class CountryRepository {
  Future<Either<Failure, List<CountrySummary>>> getCountries();
  Future<Either<Failure, CountryDetails>> getCountryDetails(String cca2);
  Future<Either<Failure, List<CountrySummary>>> searchCountries(String query);
}
