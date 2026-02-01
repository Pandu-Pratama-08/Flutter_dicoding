import 'package:flutter/material.dart';
import '../pages/detail_page.dart';
import '../widgets/movie_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> movies = const [
    {
      'title': 'Inception',
      'poster': 'https://m.media-amazon.com/images/I/51zUbui+gbL._AC_.jpg',
      'desc': 'A thief who steals corporate secrets through dream-sharing technology.'
    },
    {
      'title': 'The Batman',
      'poster': 'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
      'desc': 'A team of explorers travel through a wormhole in space in an attempt .'
    },
    {
      'title': 'Spider-Man : No Way Home',
      'poster': 'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg',
      'desc': 'Spider-Man seeks the help of Doctor Strange to restore his secret identity.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorite Movies'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: constraints.maxWidth > 600 ? 3 : 1, // responsif web/mobile
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: constraints.maxWidth > 600 ? 0.7 : 2.5,
            ),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(movie: movie),
                    ),
                  );
                },
                child: MovieCard(
                  title: movie['title']!,
                  poster: movie['poster']!,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
