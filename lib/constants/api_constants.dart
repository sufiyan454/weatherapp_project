
class ApiConstants {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String apikey = '5f4b956a6525714d5678ed7a916253a8';
  static const String units = "metric";
  static const String defaultCity = "Delhi";

  static String currentWeather(String city) =>
      "$baseUrl/weather?q=$city&appid=$apikey&units=$units";
}