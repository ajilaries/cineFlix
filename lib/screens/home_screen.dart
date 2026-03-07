import 'package:flutter/material.dart';
import '../widgets/movie_row.dart';
import '../widgets/featured_banner.dart';
import '../services/movie_api_service.dart';
import '../utils/api_urls.dart';
import '../models/movie_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final MovieApiService apiService = MovieApiService();

  late Future<List<Movie>> trendingMovies;
  late Future<List<Movie>> popularMovies;
  late Future<List<Movie>> topRatedMovies;
  late Future<List<Movie>> upcomingMovies;

  @override
  void initState() {
    super.initState();

    trendingMovies = apiService.fetchMovies(ApiUrl.trending);
    popularMovies = apiService.fetchMovies(ApiUrl.popular);
    topRatedMovies = apiService.fetchMovies(ApiUrl.topRated);
    upcomingMovies = apiService.fetchMovies(ApiUrl.upcoming);
  }

  Widget buildMovieSection(String title, Future<List<Movie>> futureMovies) {
    return FutureBuilder<List<Movie>>(

      future: futureMovies,

      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(child: Text("Error loading movies"));
        }

        final movies = snapshot.data!;

        return MovieRow(
          title: title,
          movies: movies,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "CinFlix",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const FeaturedBanner(),

            buildMovieSection("Trending Now", trendingMovies),

            buildMovieSection("Popular Movies", popularMovies),

            buildMovieSection("Top Rated", topRatedMovies),

            buildMovieSection("Upcoming", upcomingMovies),

          ],
        ),
      ),
    );
  }
}