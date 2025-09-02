import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../core/helpers.dart';
import '../models/movie_detail.dart';
import '../providers/movie_detail_provider.dart';
import '../providers/watchlist_provider.dart';
import '../widgets/cast_list.dart';
import '../widgets/network_image.dart';
import '../widgets/rating_chip.dart';
import '../widgets/trailer_player.dart';

class MovieDetailScreen extends StatelessWidget {
  static const routeName = '/movie';
  final int movieId;
  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MovieDetailProvider(movieId)..fetchAll(),
      child: const _MovieDetailBody(),
    );
  }
}

class _MovieDetailBody extends StatelessWidget {
  const _MovieDetailBody();

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MovieDetailProvider>();
    final detail = p.detail;
    final watch = context.watch<WatchlistProvider>();

    return Scaffold(
      body:
          detail == null
              ? p.loading
                  ? const Center(child: CircularProgressIndicator())
                  : Center(child: Text(p.error ?? 'No data'))
              : CustomScrollView(
                slivers: [
                  SliverAppBar(
                    expandedHeight: 230,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        detail.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      background: NetImage(
                        detail.backdropPath != null
                            ? '${AppConstants.imageBaseUrlOriginal}${detail.backdropPath}'
                            : null,
                        fit: BoxFit.cover,
                      ),
                    ),
                    actions: [
                      Builder(
                        builder: (ctx) {
                          final id = p.detail?.id;
                          final inList =
                              id != null ? watch.contains(id) : false;
                          return IconButton(
                            icon: Icon(
                              inList ? Icons.favorite : Icons.favorite_border,
                              color: inList ? Colors.redAccent : null,
                            ),
                            onPressed: () async {
                              if (id == null || detail == null) return;
                              if (watch.contains(id)) {
                                await watch.remove(id);
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  const SnackBar(
                                    content: Text('Removed from watchlist'),
                                  ),
                                );
                              } else {
                                await watch.add(detail.toMovie());
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  const SnackBar(
                                    content: Text('Added to watchlist'),
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: SizedBox(
                                  width: 120,
                                  child: AspectRatio(
                                    aspectRatio: 2 / 3,
                                    child: NetImage(
                                      detail.posterPath != null
                                          ? '${AppConstants.imageBaseUrlW500}${detail.posterPath}'
                                          : null,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      detail.title,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Release: ${detail.releaseDate ?? 'N/A'}',
                                    ),
                                    const SizedBox(height: 6),
                                    RatingChip(rating: detail.voteAverage),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Runtime: ${formatRuntime(detail.runtime)}',
                                    ),
                                    const SizedBox(height: 6),
                                    Wrap(
                                      spacing: 6,
                                      runSpacing: -8,
                                      children:
                                          detail.genres
                                              .map(
                                                (g) =>
                                                    Chip(label: Text(g.name)),
                                              )
                                              .toList(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Overview',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            detail.overview.isEmpty
                                ? 'No overview available.'
                                : detail.overview,
                          ),
                          const SizedBox(height: 16),
                          if (p.directors.isNotEmpty) ...[
                            const Text(
                              'Crew',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children:
                                  p.directors
                                      .map(
                                        (d) => Chip(
                                          label: Text('Director: ${d.name}'),
                                        ),
                                      )
                                      .toList(),
                            ),
                            const SizedBox(height: 16),
                          ],
                          CastList(cast: p.cast),
                          const SizedBox(height: 16),
                          if (p.trailer != null &&
                              p.trailer!.key.isNotEmpty) ...[
                            const Text(
                              'Trailer',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            AspectRatio(
                              aspectRatio: 16 / 9,
                              child: TrailerPlayer(youtubeKey: p.trailer!.key),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
    );
  }
}
