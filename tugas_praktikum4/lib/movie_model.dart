// File: lib/movie_model.dart

class Movie {
  final String title;        // Judul film
  final String overview;     // Deskripsi film
  final String posterPath;   // URL poster film (lengkap)

  Movie({
    required this.title,
    required this.overview,
    required this.posterPath,
  });

  // Factory untuk mengubah JSON menjadi objek Movie
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? "No Title",
      overview: json['overview'] ?? "No Description",
      // poster_path dari API hanya potongan: "/abcd.jpg"
      // maka harus digabung dengan base URL
      posterPath: "https://image.tmdb.org/t/p/w500${json['poster_path']}",
    );
  }
}