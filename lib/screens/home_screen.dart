import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movie_provider.dart';
import '../providers/watchlist_provider.dart';
import '../widgets/movie_list.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<MovieProvider>().loadHome();
      context.read<WatchlistProvider>().init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MovieProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('MovieVibe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/watchlist'),
          ),
        ],
      ),
      body:
          p.loading
              ? const Center(child: CircularProgressIndicator())
              : p.error != null
              ? Center(child: Text('Error: \${p.error}'))
              : RefreshIndicator(
                onRefresh: p.loadHome,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MovieList(
                        title: 'Trending',
                        movies: p.trending,
                        onMovieTap: (m) {
                          Navigator.pushNamed(
                            context,
                            MovieDetailScreen.routeName,
                            arguments: m.id,
                          );
                        },
                      ),
                      MovieList(
                        title: 'Now Playing',
                        movies: p.nowPlaying,
                        onMovieTap: (m) {
                          Navigator.pushNamed(
                            context,
                            MovieDetailScreen.routeName,
                            arguments: m.id,
                          );
                        },
                      ),
                      MovieList(
                        title: 'Top Rated',
                        movies: p.topRated,
                        onMovieTap: (m) {
                          Navigator.pushNamed(
                            context,
                            MovieDetailScreen.routeName,
                            arguments: m.id,
                          );
                        },
                      ),
                      MovieList(
                        title: 'Upcoming',
                        movies: p.upcoming,
                        onMovieTap: (m) {
                          Navigator.pushNamed(
                            context,
                            MovieDetailScreen.routeName,
                            arguments: m.id,
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
    );
  }
}
