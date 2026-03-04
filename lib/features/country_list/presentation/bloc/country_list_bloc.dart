import 'package:bloc/bloc.dart';
import 'package:country/features/country_list/domain/entities/country.dart';
import 'package:country/features/country_list/domain/usecases/get_countries.dart';
import 'package:country/features/country_list/domain/usecases/search_countries.dart';
import 'package:meta/meta.dart';
import 'package:rxdart/rxdart.dart';

part 'country_list_event.dart';
part 'country_list_state.dart';

class CountryListBloc extends Bloc<CountryListEvent, CountryListState> {
  final GetCountries getCountries;
  final SearchCountries searchCountriesUsecase;

  CountryListBloc({
    required this.getCountries,
    required this.searchCountriesUsecase,
  }) : super(CountryListInitial()) {
    on<GetCountriesEvent>(_onGetCountries);
    on<SearchCountriesEvent>(
      _onSearchCountries,
      transformer: (events, mapper) {
        return events
            .debounceTime(const Duration(milliseconds: 300))
            .switchMap(mapper);
      },
    );
  }

  Future<void> _onGetCountries(
    GetCountriesEvent event,
    Emitter<CountryListState> emit,
  ) async {
    emit(CountryListLoading());
    final result = await getCountries();
    result.fold(
      (failure) =>
          emit(CountryListError('Server error: ${failure.toString()}')),
      (countries) => emit(CountryListLoaded(countries)),
    );
  }

  Future<void> _onSearchCountries(
    SearchCountriesEvent event,
    Emitter<CountryListState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(GetCountriesEvent());
      return;
    }

    emit(CountryListLoading());
    final result = await searchCountriesUsecase(event.query);
    result.fold(
      (failure) =>
          emit(CountryListError('Server error: ${failure.toString()}')),
      (countries) {
        final filtered =
            countries
                .where(
                  (c) => c.name.toLowerCase().startsWith(
                    event.query.toLowerCase(),
                  ),
                )
                .toList()
              ..sort((a, b) => a.name.compareTo(b.name));
        emit(CountryListLoaded(filtered));
      },
    );
  }
}
