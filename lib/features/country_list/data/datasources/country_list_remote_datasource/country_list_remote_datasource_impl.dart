import 'dart:convert';
import 'package:country/core/error/failures.dart';
import 'package:country/features/country_list/data/datasources/country_list_remote_datasource/country_list_remote_datasource.dart';
import 'package:country/features/country_list/data/models/country_summary_model.dart';
import 'package:country/features/country_list/data/models/country_detail_model.dart';
import 'package:http/http.dart' as http;

class CountryRemoteDataSourceImpl implements CountryRemoteDataSource {
  final http.Client client;

  CountryRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CountrySummaryModel>> getCountries() async {
    try {
      final response = await client.get(
        Uri.parse(
          'https://restcountries.com/v3.1/all?fields=name,flags,population,cca2',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((json) => CountrySummaryModel.fromJson(json))
            .toList();
      } else {
        throw const ServerFailure();
      }
    } catch (e) {
      print('DATASOURCE ERROR (getAll): $e');
      rethrow;
    }
  }

  @override
  Future<List<CountrySummaryModel>> searchCountries(String query) async {
    try {
      final response = await client.get(
        Uri.parse(
          'https://restcountries.com/v3.1/name/$query?fields=name,flags,population,cca2',
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList
            .map((json) => CountrySummaryModel.fromJson(json))
            .toList();
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw const ServerFailure();
      }
    } catch (e) {
      print('DATASOURCE ERROR (search): $e');
      rethrow;
    }
  }

  @override
  Future<CountryDetailModel> getCountryDetails(String cca2) async {
    try {
      print('DATASOURCE: Fetching details for $cca2');
      final url =
          'https://restcountries.com/v3.1/alpha/$cca2?fields=name,flags,population,capital,region,subregion,area,timezones,cca2';
      print('DATASOURCE: URL: $url');

      final response = await client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));

      print('DATASOURCE: Status Code ${response.statusCode}');
      if (response.statusCode == 200) {
        final dynamic jsonResponse = json.decode(response.body);
        print('DATASOURCE: JSON decoded successfully');

        Map<String, dynamic> data;
        if (jsonResponse is List) {
          if (jsonResponse.isNotEmpty) {
            data = jsonResponse.first;
          } else {
            throw const ServerFailure('Country not found (Empty List)');
          }
        } else if (jsonResponse is Map<String, dynamic>) {
          data = jsonResponse;
        } else {
          throw const ServerFailure('Invalid JSON response format');
        }

        try {
          return CountryDetailModel.fromJson(data);
        } catch (e) {
          print('DATASOURCE: JSON Parsing Error: $e');
          throw ServerFailure('Data Parsing Error: $e');
        }
      } else {
        print('DATASOURCE: Error Response body: ${response.body}');
        throw ServerFailure('Server returned status ${response.statusCode}');
      }
    } catch (e) {
      print('DATASOURCE ERROR (details): $e');
      if (e is ServerFailure) rethrow;
      throw ServerFailure(e.toString());
    }
  }
}
