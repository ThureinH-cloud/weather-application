import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/features/weather_details/bloc/weather_detail_state.dart';
import 'package:weather_app/features/weather_details/data/model/weather_detail_model.dart';
import 'package:weather_app/features/weather_details/data/service/weather_detail_service.dart';

class WeatherDetailCubit extends Cubit<WeatherDetailState> {
  WeatherDetailCubit() : super(WeatherDetailLoading());
  final WeatherDetailService _detailService = GetIt.I
      .get<WeatherDetailService>();
  void getWeatherDetail({required num latitude, required num longitude}) async {
    try {
      emit(WeatherDetailLoading());
      WeatherDetailModel model = await _detailService.getWeatherDetail(
        latitude: latitude,
        longitude: longitude,
      );
      emit(WeatherDetailSuccess(model: model));
    } catch (e) {
      emit(WeatherDetailFailed(message: "Failed to Load"));
    }
  }
}
