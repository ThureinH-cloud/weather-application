import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/weather_details/bloc/weather_detail_cubit.dart';
import 'package:weather_app/features/weather_details/bloc/weather_detail_state.dart';
import 'package:weather_app/features/weather_details/data/model/weather_detail_model.dart';

class WeatherDetailPage extends StatefulWidget {
  const WeatherDetailPage({
    super.key,
    required this.name,
    required this.longitude,
    required this.latitude,
  });
  final String name;
  final num longitude;
  final num latitude;
  @override
  State<WeatherDetailPage> createState() => _WeatherDetailPageState();
}

class _WeatherDetailPageState extends State<WeatherDetailPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getWeatherDetail();
    });
  }

  void _getWeatherDetail() {
    BlocProvider.of<WeatherDetailCubit>(
      context,
    ).getWeatherDetail(latitude: widget.latitude, longitude: widget.longitude);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff283593),
        foregroundColor: Colors.white,
        title: Text("Weather Detail"),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff283593), Color(0xff3949AB), Color(0xff5C6BC0)],
          ),
        ),
        child: BlocBuilder<WeatherDetailCubit, WeatherDetailState>(
          builder: (context, state) {
            return switch (state) {
              WeatherDetailLoading() => Center(
                child: CircularProgressIndicator.adaptive(
                  backgroundColor: Colors.white,
                ),
              ),

              WeatherDetailSuccess(model: WeatherDetailModel model) =>
                _weatherDetail(model),

              WeatherDetailFailed() => throw UnimplementedError(),
            };
          },
        ),
      ),
    );
  }

  Widget _weatherDetail(WeatherDetailModel model) {
    CurrentWeather currentWeather = model.currentWeather!;
    DateTime? dateTime = DateTime.tryParse(currentWeather.time!);
    String updatedAt = 'Updated At ${dateTime?.hour}:${dateTime?.minute}';
    return Center(
      child: Column(
        children: [
          Text(
            widget.name,
            style: TextStyle(
              color: Colors.white,
              fontSize: 32.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            updatedAt,
            style: TextStyle(color: Colors.white, fontSize: 16.0),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentWeather.weathercode!.toCondition().toEmoji(),
                style: TextStyle(fontSize: 52),
              ),
              SizedBox(width: 20.0),
              Text(
                '${currentWeather.temperature.toString()}°C',
                style: TextStyle(color: Colors.white, fontSize: 32),
              ),
            ],
          ),
          SizedBox(height: 8.0),
          Text(
            currentWeather.weathercode!.toCondition(),
            style: TextStyle(color: Colors.white, fontSize: 32),
          ),
        ],
      ),
    );
  }
}

extension on num {
  String toCondition() {
    switch (this) {
      case 0:
        return 'Clear';
      case 1:
      case 2:
      case 3:
      case 45:
      case 48:
        return 'Cloud';
      case 51:
      case 53:
      case 55:
      case 56:
      case 57:
      case 61:
      case 63:
      case 65:
      case 66:
      case 67:
      case 80:
      case 81:
      case 82:
      case 95:
      case 96:
      case 99:
        return 'Rainy';
      case 71:
      case 73:
      case 75:
      case 77:
      case 85:
      case 86:
        return 'Snowy';
      default:
        return 'Unknown';
    }
  }
}

extension on String {
  String toEmoji() {
    switch (this) {
      case "Clear":
        return '☀️';
      case "Rainy":
        return '🌧️';
      case 'Cloud':
        return '☁️';
      case 'Snowy':
        return '🌨️';
      default:
        return 'Unknown';
    }
  }
}
