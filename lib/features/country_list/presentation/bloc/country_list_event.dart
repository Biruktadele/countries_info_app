part of 'country_list_bloc.dart';

@immutable
sealed class CountryListEvent {}

class GetCountriesEvent extends CountryListEvent {}

class SearchCountriesEvent extends CountryListEvent {
  final String query;
  SearchCountriesEvent(this.query);
}
