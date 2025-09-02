import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/movie.dart';
import '../providers/search_provider.dart';
import '../widgets/network_image.dart';
import 'movie_detail_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sp = context.watch<SearchProvider>();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search by movie title...',
            border: InputBorder.none,
          ),
          onChanged: sp.search,
        ),
      ),
      body: sp.searching
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              itemCount: sp.results.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, i) {
                final m = sp.results[i];
                final poster = m.posterPath != null ? '${AppConstants.imageBaseUrlW500}${m.posterPath}' : null;
                return ListTile(
                  leading: AspectRatio(aspectRatio: 2/3, child: NetImage(poster)),
                  title: Text(m.title),
                  subtitle: Text((m.releaseDate ?? '').isEmpty ? 'Unknown date' : m.releaseDate!),
                  trailing: Text(m.voteAverage.toStringAsFixed(1)),
                  onTap: () => Navigator.pushNamed(context, MovieDetailScreen.routeName, arguments: m.id),
                );
              },
            ),
    );
  }
}