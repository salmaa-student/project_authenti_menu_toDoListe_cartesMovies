import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MoviesApiPage extends StatefulWidget {
  const MoviesApiPage({super.key});

  @override
  State<MoviesApiPage> createState() => _MoviesApiPageState();
}

class _MoviesApiPageState extends State<MoviesApiPage> {
  // 👇 HADA HOWA L'TOKEN DYALEK 👇
  final String bearerToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0NGU1NWNkYTZiN2M5ZjMwMjU1MDA4NjcyN2Y4MmMxMCIsIm5iZiI6MTc5NjEyOTAzNC41OTUsInN1YiI6IjZiMGVjMTBhYWEyOTJkMGNmN2Y4MjM0ZSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.xUEQCaCcKz9I_iqvclnKw9CChi8qmdBsXEelYeWM5s8';

  List<dynamic> movies = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    final url = Uri.parse('https://api.themoviedb.org/3/movie/popular?language=fr-FR&page=1');

    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $bearerToken',
          'accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          movies = data['results'];
          isLoading = false;
        });
      } else {
        print('Erreur API: ${response.statusCode}');
        setState(() => isLoading = false);
      }
    } catch (e) {
      print('Erreur: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background khfif
      appBar: AppBar(
        title: const Text('Films Populaires'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
        padding: const EdgeInsets.all(8), // Padding sghir
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4, // 4 films f kola ster
          childAspectRatio: 0.6, // Twal chwiya bach ykounou sghar
          crossAxisSpacing: 8, // Espace sghir binathom
          mainAxisSpacing: 12, // Espace sghir bin l'stour
        ),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          final imagePath = 'https://image.tmdb.org/t/p/w500${movie['poster_path']}';
          final rating = movie['vote_average']?.toStringAsFixed(1) ?? '0.0';

          return GestureDetector(
            onTap: () {
              // Ila bghiti tzid page dyal détail, hna kat7et l'code
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // L'image dyal film
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8), // Zwaya sghar
                    child: Image.network(
                      imagePath,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(
                            color: Colors.grey[300],
                            child: const Icon(Icons.broken_image, size: 30),
                          ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                // Titre
                Text(
                  movie['title'] ?? 'Sans titre',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 11, // Khat sghir
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 2),
                // Note
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 11),
                    const SizedBox(width: 2),
                    Text(
                      rating,
                      style: TextStyle(
                        fontSize: 10, // Khat sghir
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}