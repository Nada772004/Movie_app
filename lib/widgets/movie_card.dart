import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/movie.dart';
import 'network_image.dart';
import 'rating_chip.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback? onTap;
  const MovieCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    final posterUrl = movie.posterPath != null ? '${AppConstants.imageBaseUrlW500}${movie.posterPath}' : null;
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 2/3,
              child: NetImage(posterUrl, borderRadius: BorderRadius.circular(12)),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: Text(
                movie.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 4),
            RatingChip(rating: movie.voteAverage),
          ],
        ),
      ),
    );
  }
}