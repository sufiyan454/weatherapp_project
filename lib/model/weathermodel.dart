class WeatherModel {
  final String cityName;
  final double temp;
  final int humidity;
  final String description;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.humidity,
    required this.description,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json["name"],
      temp: (json["main"]["temp"] as num).toDouble(),
      humidity: json["main"]["humidity"],
      description: json["weather"][0]["description"],
    );
  }
}