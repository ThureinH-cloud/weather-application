import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:weather_app/features/search_city/bloc/search_city_bloc.dart';

import 'package:weather_app/features/search_city/ui/search_city_page.dart';
import 'package:weather_app/features/weather_details/bloc/weather_detail_cubit.dart';

import 'package:weather_app/locator/locator.dart';

void main() async {
  await setUpLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SearchCityBloc()),
        BlocProvider(create: (context) => WeatherDetailCubit()),
      ],
      child: MaterialApp(home: SearchCityPage()),
    );
  }
}
