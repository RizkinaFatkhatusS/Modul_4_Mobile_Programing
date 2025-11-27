class ApiEndpoint {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = '6a6b94c73b9794ea1e36f03a3908a88f';

  static const String popularMovies = '$baseUrl/movie/popular?api_key=$apiKey';
}