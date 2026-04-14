import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import '../models/movie.dart';

class CardSwiper extends StatelessWidget {
  final List<Movie> movies;
  const CardSwiper({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return SizedBox(
      width: double.infinity,
      height: size.height * 0.6,
      child: Swiper(
        pagination: SwiperPagination(),
        autoplay: true,
        autoplayDelay: 3000,
        itemCount: movies.length,
        layout: SwiperLayout.STACK,
        itemWidth: size.width * 1.0,
        itemHeight: size.height * 0.9,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return GestureDetector(
            onTap: () =>
                Navigator.pushNamed(context, 'details', arguments: movie),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(0),
              child: FadeInImage(
                fit: BoxFit.cover,
                placeholder: AssetImage('assets/img.jpg'),
                image: NetworkImage(movie.fullPosterImg),
              ),
            ),
          );
        },
      ),
    );
  }
}
