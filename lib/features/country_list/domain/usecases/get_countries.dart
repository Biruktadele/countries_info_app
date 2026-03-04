import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/domain/repositories/country_repository.dart';
import 'package:dartz/dartz.dart';

class GetCountries {
  final CountryRepository repository;

  GetCountries(this.repository);

  Future<Either<Failure, List<CountrySummary>>> call() async {
    return await repository.getCountries();
  }
}
