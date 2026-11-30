import 'package:flutter/material.dart';
import 'package:movies_app_c20/models/movies_model.dart';
import 'package:movies_app_c20/ui/home/movie_card.dart';
import '../../core/utils/context_extentions.dart';

class ExploreTab extends StatelessWidget {
  static const defaultGenres = [
    'Action', 'Adventure', 'Animation', 'Comedy', 'Crime',
    'Drama', 'Horror', 'Romance', 'Sci-Fi', 'Thriller',
  ];

  final List<String> genres;
  final String selectedGenre;
  final ValueChanged<String> onGenreSelected;
  final List<Movie> movies;
  final void Function(Movie)? onMovieTap;

  const ExploreTab({
    super.key,
    this.genres = defaultGenres,
    required this.selectedGenre,
    required this.onGenreSelected,
    this.movies = const [],
    this.onMovieTap,
  });

  static const _bg = Color(0xFF121312);
  static const _yellow = Color(0xFFF6BD00);

  @override
  Widget build(BuildContext context) {

    final count = movies.isEmpty ? 6 : movies.length;

    return ColoredBox(
      color: _bg,

      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(height: context.height * 0.02),

            SizedBox(
              height: context.height * 0.055,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,

                padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                itemCount: genres.length,
                separatorBuilder: (_, __) =>
                    SizedBox(width: context.width * 0.02),
                itemBuilder: (_, i) {
                  final selected = genres[i] == selectedGenre;
                  return GestureDetector(
                    onTap: () => onGenreSelected(genres[i]),
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(
                          horizontal: context.width * 0.05),
                      decoration: BoxDecoration(
                        color: selected ? _yellow : Colors.transparent,
                        border: Border.all(color: _yellow, width: 1.5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        genres[i],
                        style: TextStyle(
                          color: selected ? _bg : _yellow,
                          fontSize: 16,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: context.height * 0.02),

            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.fromLTRB(
                  context.width * 0.04,
                 0,
                  context.width * 0.04,
                  context.height * 0.15,
                ),
                itemCount: count,
                gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: context.width * 0.5,
                  crossAxisSpacing: context.width * 0.045,
                  mainAxisSpacing: context.width * 0.012,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (_, i) => MovieCard(
                  movie: movies.isEmpty ? null : movies[i],
                  onTap: onMovieTap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}