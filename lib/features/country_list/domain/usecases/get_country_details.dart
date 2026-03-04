import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/domain/repositories/country_repository.dart';
import 'package:dartz/dartz.dart';

class GetCountryDetails {
  final CountryRepository repository;

  GetCountryDetails(this.repository);

  Future<Either<Failure, CountryDetails>> call(String cca2) async {
    return await repository.getCountryDetails(cca2);
  }
}
