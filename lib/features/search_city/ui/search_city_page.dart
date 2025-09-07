import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/features/search_city/bloc/search_city_bloc.dart';
import 'package:weather_app/features/search_city/bloc/search_city_event.dart';
import 'package:weather_app/features/search_city/bloc/search_city_state.dart';
import 'package:weather_app/features/search_city/data/models/city_search_model.dart';
import 'package:weather_app/features/weather_details/ui/weather_detail_page.dart';

class SearchCityPage extends StatefulWidget {
  const SearchCityPage({super.key});

  @override
  State<SearchCityPage> createState() => _SearchCityPageState();
}

class _SearchCityPageState extends State<SearchCityPage> {
  final TextEditingController _textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            TextField(
              controller: _textEditingController,
              onChanged: (value) {
                _searchCity();
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                hintText: 'Search city',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            Expanded(
              child: BlocConsumer<SearchCityBloc, SearchCityState>(
                builder: (context, state) {
                  return switch (state) {
                    // TODO: Handle this case.
                    SearchCityInitial() => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, size: 34),
                          SizedBox(height: 12),
                          Text("Search Here"),
                        ],
                      ),
                    ),
                    // TODO: Handle this case.
                    SearchCityLoading() => Center(
                      child: CircularProgressIndicator.adaptive(),
                    ),
                    // TODO: Handle this case.
                    SearchCitySuccess(model: CitySearchModel model) =>
                      _citiesList(model),
                    // TODO: Handle this case.
                    SearchCityFailed(message: String message) => Center(
                      child: Column(
                        children: [
                          Text(message),
                          ElevatedButton(
                            onPressed: () {},
                            child: Text("Try Again"),
                          ),
                        ],
                      ),
                    ),
                  };
                },
                listener: (context, state) {
                  if (state is SearchCityFailed) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("You search wrong cities")),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _citiesList(CitySearchModel cityModel) {
    List<Results> cities = cityModel.results ?? [];
    return ListView.builder(
      itemCount: cities.length,
      itemBuilder: (context, index) {
        Results city = cities[index];
        return Card(
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WeatherDetailPage(
                    name: city.name ?? "",
                    longitude: city.longitude ?? 0,
                    latitude: city.latitude ?? 0,
                  ),
                ),
              );
            },
            title: Text(city.name ?? ""),
            subtitle: Text(city.country ?? ""),
          ),
        );
      },
    );
  }

  void _searchCity() {
    String city = _textEditingController.text.trim();
    if (city.isNotEmpty) {
      BlocProvider.of<SearchCityBloc>(
        context,
      ).add(SearchRequestedEvent(city: city));
    }
  }
}
