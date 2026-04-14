class Movie {
  int id;
  String title;
  String originalTitle;
  String overview;
  String posterPath;
  String backdropPath;
  double voteAverage;
  String releaseDate;
  double popularity;
  bool adult;
  List<int> genreIds;

  Movie({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.popularity,
    required this.adult,
    required this.genreIds
  });

  factory Movie.fromJson(Map<String, dynamic> json){

    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      originalTitle: json['original_title'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      voteAverage: json['vote_average'] != null
          ? json['vote_average'].toDouble()
          : 0.0,
      releaseDate: json['release_date'] ?? '',
      popularity: json['popularity'] != null
          ? json['popularity'].toDouble()
          : 0.0,
      adult: json['adult'] ?? false,
      genreIds: json['genre_ids'] != null
          ? List<int>.from(json['genre_ids'])
          : []
    );
  }

  String get fullPosterImg {
    if(posterPath.isNotEmpty){
      return 'https://image.tmdb.org/t/p/w500$posterPath';
    }
    return 'https://i.stack.imgur.com/GNhxO.png';
  }

  String get fullBackdropPath {
    if(backdropPath.isNotEmpty){
      return 'https://image.tmdb.org/t/p/w500$backdropPath';
    }
    return 'https://i.stack.imgur.com/GNhxO.png';
  }
}