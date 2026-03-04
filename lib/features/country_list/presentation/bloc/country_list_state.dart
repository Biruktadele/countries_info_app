part of 'country_list_bloc.dart';

@immutable
sealed class CountryListState {}

final class CountryListInitial extends CountryListState {}

final class CountryListLoading extends CountryListState {}

final class CountryListLoaded extends CountryListState {
  final List<CountrySummary> countries;
  CountryListLoaded(this.countries);
}

final class CountryListError extends CountryListState {
  final String message;
  CountryListError(this.message);
}
