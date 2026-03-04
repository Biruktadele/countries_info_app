import 'package:equatable/equatable.dart';
import 'package:country/features/country_list/domain/entities/country.dart';

sealed class CountryDetailsEvent extends Equatable {
  const CountryDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetCountryDetailsEvent extends CountryDetailsEvent {
  final String cca2;

  const GetCountryDetailsEvent(this.cca2);

  @override
  List<Object> get props => [cca2];
}

class ToggleFavoriteEvent extends CountryDetailsEvent {
  final CountryDetails country;

  const ToggleFavoriteEvent(this.country);

  @override
  List<Object> get props => [country];
}

class CheckFavoriteStatusEvent extends CountryDetailsEvent {
  final String cca2;

  const CheckFavoriteStatusEvent(this.cca2);

  @override
  List<Object> get props => [cca2];
}
