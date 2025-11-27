// File: lib/movie_page.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'movie_model.dart';

class MoviePage extends StatefulWidget {
  const MoviePage({super.key});

  @override
  State<MoviePage> createState() => _MoviePageState();
}

class _MoviePageState extends State<MoviePage> {
  List<Movie> movies = [];
  bool isLoading = true;

  final TextEditingController searchController = TextEditingController();

  // Ganti dengan API KEY kamu!
  final String apiKey = "6a6b94c73b9794ea1e36f03a3908a88f";

  @override
  void initState() {
    super.initState();
    fetchNowPlaying();
  }

  // =============================
  // Fetch Now Playing
  // =============================
  Future<void> fetchNowPlaying() async {
    final url =
        "https://api.themoviedb.org/3/movie/now_playing?api_key=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List resultList = data["results"];

      movies = resultList.map((json) => Movie.fromJson(json)).toList();

      setState(() {
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      throw Exception("Gagal memuat data Now Playing");
    }
  }

  // =============================
  // Search Movie
  // =============================
  Future<void> searchMovie(String query) async {
    if (query.isEmpty) {
      fetchNowPlaying();
      return;
    }

    final url =
        "https://api.themoviedb.org/3/search/movie?api_key=$apiKey&query=$query";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List resultList = data["results"];

      setState(() {
        movies = resultList.map((json) => Movie.fromJson(json)).toList();
      });
    } else {
      throw Exception("Gagal mencari film");
    }
  }

  // =============================
  // UI
  // =============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Movie Playing"),
      ),

      body: Column(
        children: [
          // ======= SEARCH BAR ==========
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      labelText: "Cari Film...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),

                // ===== ICON SEARCH BUTTON =====
                IconButton(
                  onPressed: () {
                    searchMovie(searchController.text);
                  },
                  icon: const Icon(Icons.search, size: 30),
                ),
              ],
            ),
          ),

          // ========= HASIL ==============
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: movies.length,
                    itemBuilder: (context, index) {
                      final movie = movies[index];

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Image.network(
                            movie.posterPath,
                            width: 70,
                            fit: BoxFit.cover,
                          ),
                          title: Text(movie.title),
                          subtitle: Text(
                            movie.overview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}