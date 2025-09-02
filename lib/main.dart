import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'providers/movie_detail_provider.dart';
import 'providers/movie_provider.dart';
import 'providers/search_provider.dart';
import 'providers/watchlist_provider.dart';
import 'screens/home_screen.dart';
import 'screens/movie_detail_screen.dart';
import 'screens/search_screen.dart';
import 'screens/watchlist_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('watchlistBox');
  runApp(const MovieVerseApp());
}

class MovieVerseApp extends StatelessWidget {
  const MovieVerseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MovieProvider()),
        ChangeNotifierProvider(create: (_) => SearchProvider()),
        ChangeNotifierProvider(create: (_) => WatchlistProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MovieVerse',
        theme: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(),
          appBarTheme: const AppBarTheme(centerTitle: true),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
        routes: {
          '/search': (_) => const SearchScreen(),
          '/watchlist': (_) => const WatchlistScreen(),
          MovieDetailScreen.routeName: (context) {
            final id = ModalRoute.of(context)!.settings.arguments as int;
            return MovieDetailScreen(movieId: id);
          },
        },
      ),
    );
  }
}