import 'package:flutter/material.dart';
import 'movie_card.dart';

class MovieRow extends StatelessWidget {

  final String title;

  const MovieRow({super.key, required this.title});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        SizedBox(
          height: 200,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,

            itemBuilder: (context, index) {
              return const MovieCard();
            },
          ),
        )
      ],
    );
  }
}