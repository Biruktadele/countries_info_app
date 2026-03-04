import 'package:equatable/equatable.dart';
import 'package:country/features/country_list/domain/entities/country.dart';

sealed class CountryDetailsState extends Equatable {
  const CountryDetailsState();

  @override
  List<Object?> get props => [];
}

final class CountryDetailsInitial extends CountryDetailsState {}

final class CountryDetailsLoading extends CountryDetailsState {}

final class CountryDetailsLoaded extends CountryDetailsState {
  final CountryDetails details;
  final bool isFavorite;

  const CountryDetailsLoaded(this.details, {this.isFavorite = false});

  @override
  List<Object?> get props => [details, isFavorite];
}

final class CountryDetailsError extends CountryDetailsState {
  final String message;

  const CountryDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
