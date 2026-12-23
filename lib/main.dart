import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'data/movie_remote_source.dart';
import 'data/movie_repository_impl.dart';
import 'domain/movie_repository.dart';
import 'ui/movie_screen.dart';
import 'ui/movie_view_model.dart';
import 'ui/theme_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  runApp(
    MultiProvider(
      providers: [
        Provider<MovieRemoteSource>(
          create: (_) => MovieRemoteSource(),
        ),
        Provider<MovieRepository>(
          create: (context) => MovieRepositoryImpl(
            context.read<MovieRemoteSource>(),
          ),
        ),
        ChangeNotifierProvider<MovieViewModel>(
          create: (context) => MovieViewModel(
            context.read<MovieRepository>(),
          )..loadMovies(),
        ),
        ChangeNotifierProvider<ThemeViewModel>(
          create: (_) => ThemeViewModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const _pink = Color(0xFFE91E63);

  @override
  Widget build(BuildContext context) {
    final themeViewModel = context.watch<ThemeViewModel>();

    return MaterialApp(
      title: 'Movie App',
      debugShowCheckedModeBanner: false,
      themeMode: themeViewModel.mode,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      home: const MovieScreen(),
    );
  }

  ThemeData _buildLightTheme() {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color.fromARGB(255, 249, 55, 149),
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color.fromARGB(255, 233, 30, 165),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFFFD9E2),
      onPrimaryContainer: const Color(0xFF3E001D),
      surface: const Color(0xFFFFF8F9),
      onSurface: const Color(0xFF201A1B),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFFFEFF3),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: _pink,
        foregroundColor: Colors.white,
      ),
      iconTheme: const IconThemeData(color: _pink),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _pink,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  ThemeData _buildDarkTheme() {
    final scheme = ColorScheme.fromSeed(
      seedColor: _pink,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFFF4D8A),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFF6B0024),
      onPrimaryContainer: const Color(0xFFFFD9E2),
      surface: const Color(0xFF201016),
      onSurface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF140A0F),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Color(0xFF201016),
        foregroundColor: Color.fromARGB(255, 255, 77, 222),
      ),
      iconTheme: const IconThemeData(color: Color.fromARGB(255, 255, 77, 202)),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 255, 77, 199),
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}