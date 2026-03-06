import 'package:flutter/material.dart';
import '../widgets/movie_row.dart';
import '../widgets/featured_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "CineFlix",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15)
        ],
      ),

      body: SingleChildScrollView(

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            FeaturedBanner(),

            MovieRow(title: "Trending Now"),

            MovieRow(title: "Popular Movies"),

            MovieRow(title: "Top Rated"),

            MovieRow(title: "Upcoming"),
          ],
        ),
      ),
    );
  }
}