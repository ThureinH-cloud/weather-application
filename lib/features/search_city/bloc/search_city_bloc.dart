import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:rxdart/rxdart.dart';
import 'package:weather_app/features/search_city/bloc/search_city_event.dart';
import 'package:weather_app/features/search_city/bloc/search_city_state.dart';
import 'package:weather_app/features/search_city/data/models/city_search_model.dart';
import 'package:weather_app/features/search_city/data/services/search_city_service.dart';

class SearchCityBloc extends Bloc<SearchCityEvent, SearchCityState> {
  final SearchCityService _searchCityService = GetIt.I.get<SearchCityService>();
  SearchCityBloc() : super(SearchCityInitial()) {
    on<SearchRequestedEvent>(
      _searchCity,
      transformer: (events, mapper) =>
          events.debounceTime(Duration(milliseconds: 500)).switchMap(mapper),
    );
  }
  void _searchCity(SearchRequestedEvent event, Emitter emit) async {
    try {
      emit(SearchCityLoading());
      CitySearchModel model = await _searchCityService.searchCities(event.city);
      emit(SearchCitySuccess(model: model));
    } catch (e) {
      emit(SearchCityFailed(message: "Failed To Load"));
    }
  }
}
