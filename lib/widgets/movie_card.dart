import 'package:flutter/material.dart';
import '../models/movie_model.dart';

class MovieCard extends StatelessWidget {

  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 130,
      margin: const EdgeInsets.only(left: 12),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),

        child: Image.network(
          "https://image.tmdb.org/t/p/w500${movie.posterPath}",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}