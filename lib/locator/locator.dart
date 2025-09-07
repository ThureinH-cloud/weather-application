import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:weather_app/common/url_const.dart';
import 'package:weather_app/features/search_city/data/services/search_city_service.dart';
import 'package:weather_app/features/weather_details/data/service/weather_detail_service.dart';

Future<void> setUpLocator() async {
  GetIt getIt = GetIt.I;
  Dio dio = Dio(BaseOptions(baseUrl: UrlConst.searchBaseUrl))
    ..interceptors.add(PrettyDioLogger());
  getIt.registerSingleton<Dio>(dio);
  Dio dioWeather = Dio(BaseOptions(baseUrl: UrlConst.weatherDetailBaseUrl))
    ..interceptors.add(PrettyDioLogger());
  getIt.registerSingleton<Dio>(dioWeather, instanceName: "weather");
  getIt.registerLazySingleton<SearchCityService>(() => SearchCityService());
  getIt.registerLazySingleton<WeatherDetailService>(
    () => WeatherDetailService(),
  );
}
