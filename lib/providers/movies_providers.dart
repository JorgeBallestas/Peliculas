import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/movie.dart';
import 'dart:convert';

class MoviesProvider extends ChangeNotifier {
  List<Movie> onDisplayMovies = [];

  final String _apiKey = '1f95501c6bd71f3e09188e5dfbd01e3e';
  final String _baseUrl = 'api.themoviedb.org';
  final String _language = 'en-US';

  MoviesProvider() {
    print('MoviesProvider inicializado');
    getOnDisplayMovies();
  }

  Future<void> getOnDisplayMovies() async {
    final url = Uri.https(_baseUrl, '/3/movie/now_playing', {
      'api_key': _apiKey,
      'language': _language,
      'page': '1',
    });

    print(url);

    final response = await http.get(url);

    print(response.statusCode);

    final Map<String, dynamic> decodedData = json.decode(response.body);

    final List movies = decodedData['results'];

    onDisplayMovies = movies.map((movie) => Movie.fromJson(movie)).toList();

    if (onDisplayMovies.isNotEmpty) {
      print(onDisplayMovies[0].title);
    }
    notifyListeners();
  }
}
