import 'package:weather_app/features/weather_details/data/model/weather_detail_model.dart';

sealed class WeatherDetailState {}

class WeatherDetailLoading extends WeatherDetailState {}

class WeatherDetailSuccess extends WeatherDetailState {
  final WeatherDetailModel model;

  WeatherDetailSuccess({required this.model});
}

class WeatherDetailFailed extends WeatherDetailState {
  final String message;

  WeatherDetailFailed({required this.message});
}
