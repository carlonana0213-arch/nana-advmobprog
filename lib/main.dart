import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/movieProvider.dart';
import 'pages/movieListPage.dart';
import 'pages/favouritesPage.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MovieProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Movie Favorites',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    MovieListPage(),
    FavoritesPage(),
  ];

  @override
  Widget build(BuildContext context) {
 
    final movieProvider = Provider.of<MovieProvider>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          _selectedIndex == 0
              ? "Movie List"
              : "Favorite Movies",
        ),
      ),

      body: _pages[_selectedIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        destinations: [

          const NavigationDestination(
            icon: Icon(Icons.movie),
            label: "Movies",
          ),

          NavigationDestination(
            icon: Badge(
              isLabelVisible: movieProvider.favoriteCount > 0,
              label: Text(
                movieProvider.favoriteCount.toString(),
              ),
              child: const Icon(Icons.favorite),
            ),
            label: "Favorites",
          ),
        ],
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}