class ApiUrls {
  static const String apiKey = "";

  static const String trending = "";
}
class ApiUrl {

  static const String apiKey = "YOUR_API_KEY";

  static const String trending =
      "https://api.themoviedb.org/3/trending/movie/day?api_key=$apiKey";

  static const String popular =
      "https://api.themoviedb.org/3/movie/popular?api_key=$apiKey";

  static const String topRated =
      "https://api.themoviedb.org/3/movie/top_rated?api_key=$apiKey";

  static const String upcoming =
      "https://api.themoviedb.org/3/movie/upcoming?api_key=$apiKey";
}