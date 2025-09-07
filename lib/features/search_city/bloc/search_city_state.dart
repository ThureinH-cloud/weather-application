import '../data/models/city_search_model.dart';

sealed class SearchCityState {}

class SearchCityInitial extends SearchCityState {}

class SearchCityLoading extends SearchCityState {}

class SearchCitySuccess extends SearchCityState {
  final CitySearchModel model;
  SearchCitySuccess({required this.model});
}

class SearchCityFailed extends SearchCityState {
  final String message;
  SearchCityFailed({required this.message});
}
