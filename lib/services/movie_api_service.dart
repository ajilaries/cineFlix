import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class MovieApiService {

  Future<List<Movie>> fetchMovies(String url) async {

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data = json.decode(response.body);

      List results = data['results'];

      return results.map((movie) => Movie.fromJson(movie)).toList();

    } else {
      throw Exception("Failed to load movies");
    }
  }
}