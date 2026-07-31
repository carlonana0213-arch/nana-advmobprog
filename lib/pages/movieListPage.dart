import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movieProvider.dart';
import '../widgets/movieCard.dart';

class MovieListPage extends StatelessWidget {
  const MovieListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Listen to the MovieProvider
    final movieProvider = Provider.of<MovieProvider>(context);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: movieProvider.movies.length,
      itemBuilder: (context, index) {
        return MovieCard(
          movie: movieProvider.movies[index],
        );
      },
    );
  }
}