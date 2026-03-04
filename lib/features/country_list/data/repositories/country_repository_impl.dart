import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/data/datasources/country_list_remote_datasource/country_list_remote_datasource.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/domain/repositories/country_repository.dart';
import 'package:dartz/dartz.dart';

class CountryRepositoryImpl implements CountryRepository {
  final CountryRemoteDataSource remoteDataSource;

  CountryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CountrySummary>>> getCountries() async {
    try {
      final remoteCountries = await remoteDataSource.getCountries();
      return Right(remoteCountries);
    } on ServerFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CountryDetails>> getCountryDetails(String cca2) async {
    try {
      final remoteDetails = await remoteDataSource.getCountryDetails(cca2);
      return Right(remoteDetails);
    } on ServerFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<CountrySummary>>> searchCountries(
    String query,
  ) async {
    try {
      final searchResults = await remoteDataSource.searchCountries(query);
      return Right(searchResults);
    } on ServerFailure catch (e) {
      return Left(e);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
