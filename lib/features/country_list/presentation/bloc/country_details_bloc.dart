import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country/core/database/database_helper.dart';
import 'package:country/features/country_list/domain/usecases/get_country_details.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'country_details_event.dart';
import 'country_details_state.dart';

class CountryDetailsBloc
    extends Bloc<CountryDetailsEvent, CountryDetailsState> {
  final GetCountryDetails getCountryDetails;
  final DatabaseHelper dbHelper;

  CountryDetailsBloc({required this.getCountryDetails, required this.dbHelper})
    : super(CountryDetailsInitial()) {
    on<GetCountryDetailsEvent>(_onGetDetails);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<CheckFavoriteStatusEvent>(_onCheckFavorite);
  }

  Future<void> _onGetDetails(
    GetCountryDetailsEvent event,
    Emitter<CountryDetailsState> emit,
  ) async {
    print('BLOC: Handling GetCountryDetailsEvent for ${event.cca2}');
    emit(CountryDetailsLoading());
    try {
      // 1. Try to load from Local Database first
      final localData = await dbHelper.getFavorite(event.cca2);
      bool isFavorited = localData != null;

      if (isFavorited) {
        print('BLOC: Found local data for ${event.cca2}');
        // Check if data is COMPLETE (not just basic info from list)
        final region = localData['region'];

        if (region != null && region != 'N/A' && region != '') {
          final details = CountryDetails(
            name: localData['name'],
            flag: localData['flag'],
            population: localData['population'],
            capital: localData['capital'] ?? 'N/A',
            region: region,
            subregion: localData['subregion'] ?? '',
            area: localData['area'] ?? 0.0,
            timezones: (localData['timezones'] as String?)?.split(',') ?? [],
            cca2: localData['cca2'],
          );
          emit(CountryDetailsLoaded(details, isFavorite: true));
          return;
        }
        print(
          'BLOC: Local data exists but is INCOMPLETE. Fetching remote to fill gaps...',
        );
      }

      // 2. Fetch from Remote
      print('BLOC: Fetching remote for ${event.cca2}');
      final result = await getCountryDetails(event.cca2);

      await result.fold(
        (failure) async {
          print('BLOC: Failure from usecase: ${failure.message}');
          emit(
            CountryDetailsError('Failed to load details: ${failure.message}'),
          );
        },
        (details) async {
          print('BLOC: Success from remote for ${details.name}');

          // If it was already favorited but incomplete, UPDATE the database
          if (isFavorited) {
            print('BLOC: Updating incomplete favorite with full details');
            await dbHelper.insertFavorite({
              'cca2': details.cca2,
              'name': details.name,
              'flag': details.flag,
              'population': details.population,
              'capital': details.capital,
              'region': details.region,
              'subregion': details.subregion,
              'area': details.area,
              'timezones': details.timezones.join(','),
            });
          }

          emit(CountryDetailsLoaded(details, isFavorite: isFavorited));
        },
      );
    } catch (e) {
      print('BLOC CRITICAL ERROR: $e');
      emit(CountryDetailsError('Critical Error: $e'));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<CountryDetailsState> emit,
  ) async {
    final isFav = await dbHelper.isFavorite(event.country.cca2);
    if (isFav) {
      await dbHelper.deleteFavorite(event.country.cca2);
    } else {
      await dbHelper.insertFavorite({
        'cca2': event.country.cca2,
        'name': event.country.name,
        'flag': event.country.flag,
        'population': event.country.population,
        'capital': event.country.capital,
        'region': event.country.region,
        'subregion': event.country.subregion,
        'area': event.country.area,
        'timezones': event.country.timezones.join(','),
      });
    }

    if (state is CountryDetailsLoaded) {
      final currentState = state as CountryDetailsLoaded;
      emit(CountryDetailsLoaded(currentState.details, isFavorite: !isFav));
    }
  }

  Future<void> _onCheckFavorite(
    CheckFavoriteStatusEvent event,
    Emitter<CountryDetailsState> emit,
  ) async {
    final isFav = await dbHelper.isFavorite(event.cca2);
    if (state is CountryDetailsLoaded) {
      final currentState = state as CountryDetailsLoaded;
      emit(CountryDetailsLoaded(currentState.details, isFavorite: isFav));
    }
  }
}
