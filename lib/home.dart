import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/screens/cubit/home_cubit.dart';

class MyHome extends StatelessWidget {
  MyHome({super.key});
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Weather App'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextFormField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search_outlined),
                hintText: 'Enter City Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onFieldSubmitted: (value) {
                final city = value.trim();
                if (city.isNotEmpty) {
                  context.read<HomeCubit>().fetchWeatherByCity(city);
                }
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is WeatherLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is WeatherLoaded) {
                    final weather = state.weather;
                    return Center(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 10,
                              offset: const Offset(2, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'City Name: ${weather.cityName}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Icon(
                              getWeatherIcon(weather.temp, weather.description),
                              size: 70,
                              color: getIconColor(weather.temp),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              '${weather.temp} °C',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              weather.description,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 25),

                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: const Offset(2, 3),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.water_drop_outlined,
                                    color: Colors.blueAccent,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    "Humidity: ${weather.humidity}%",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else if (state is WeatherError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  return const Center(
                    child: Text('Search for a city to see weather'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData getWeatherIcon(double temp, String description) {
    if (description.toLowerCase().contains("rain")) {
      return Icons.cloudy_snowing;
    } else if (description.toLowerCase().contains("cloud")) {
      return Icons.cloud;
    } else if (description.toLowerCase().contains("snow")) {
      return Icons.ac_unit;
    } else if (description.toLowerCase().contains("storm")) {
      return Icons.thunderstorm;
    }

    if (temp <= 10) {
      return Icons.ac_unit;
    } else if (temp > 10 && temp <= 25) {
      return Icons.wb_cloudy;
    } else {
      return Icons.wb_sunny;
    }
  }

  Color getIconColor(double temp) {
    if (temp <= 10) {
      return Colors.lightBlueAccent;
    } else if (temp > 10 && temp <= 25) {
      return Colors.orangeAccent;
    } else {
      return Colors.redAccent;
    }
  }
}