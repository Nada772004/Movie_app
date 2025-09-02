import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/watchlist_provider.dart';
import '../widgets/movie_card.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final p = context.read<WatchlistProvider>();
      await p.init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<WatchlistProvider>();
    final items = p.items;
    return Scaffold(
      appBar: AppBar(title: const Text('Watchlist')),
      body:
          items.isEmpty
              ? const Center(child: Text('No movies in watchlist yet.'))
              : GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: items.length,
                itemBuilder: (c, i) {
                  final m = items[i];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: MovieCard(
                          movie: m,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/movie',
                              arguments: m.id,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
    );
  }
}
