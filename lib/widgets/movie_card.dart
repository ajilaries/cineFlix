import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 130,
      margin: const EdgeInsets.only(left: 12),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),

        child: Image.network(
          "https://image.tmdb.org/t/p/w500/8UlWHLMpgZm9bx6QYh0NFoq67TZ.jpg",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}