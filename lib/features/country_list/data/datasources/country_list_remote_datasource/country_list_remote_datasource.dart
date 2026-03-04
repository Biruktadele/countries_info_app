import 'package:country/features/country_list/data/models/country_summary_model.dart';
import 'package:country/features/country_list/data/models/country_detail_model.dart';

abstract class CountryRemoteDataSource {
  Future<List<CountrySummaryModel>> getCountries();
  Future<List<CountrySummaryModel>> searchCountries(String query);
  Future<CountryDetailModel> getCountryDetails(String cca2);
}
