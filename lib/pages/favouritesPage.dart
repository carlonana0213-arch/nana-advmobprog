import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/movieProvider.dart';
import '../widgets/movieCard.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final movieProvider = Provider.of<MovieProvider>(context);

    return Column(
      children: [

        // Favorite Counter
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Movies Added: ${movieProvider.favoriteCount}",
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Favorites List
        Expanded(
          child: movieProvider.favoriteMovies.isEmpty
              ? const Center(
                  child: Text(
                    "No favorite movies yet.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: movieProvider.favoriteMovies.length,
                  itemBuilder: (context, index) {
                    return MovieCard(
                      movie: movieProvider.favoriteMovies[index],
                    );
                  },
                ),
        ),

        // Clear Button
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.delete),
              label: const Text("Clear Favorites"),
              onPressed: movieProvider.favoriteMovies.isEmpty
                  ? null
                  : () {
                      movieProvider.clearFavorites();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Favorites cleared."),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
            ),
          ),
        ),
      ],
    );
  }
}