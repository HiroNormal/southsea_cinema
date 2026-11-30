import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/views/movie_listing_view.dart';
import 'package:southsea_cinema/views/settings_view.dart';

void main() {
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatefulWidget {
  const SouthseaCinemaApp({super.key});

  @override
  State<SouthseaCinemaApp> createState() => _SouthseaCinemaAppState();
}

class _SouthseaCinemaAppState extends State<SouthseaCinemaApp> {
  static const String _themeModePreferenceKey = 'theme_mode';
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  ThemeMode _themeMode = ThemeMode.dark;
  bool _themeModeChanged = false;

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    final String? savedThemeMode =
        await _preferences.getString(_themeModePreferenceKey);
    if (!mounted || _themeModeChanged || savedThemeMode == null) {
      return;
    }

    setState(() {
      _themeMode = savedThemeMode == ThemeMode.light.name
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  Future<void> _setThemeMode(ThemeMode themeMode) async {
    setState(() {
      _themeModeChanged = true;
      _themeMode = themeMode;
    });
    await _preferences.setString(_themeModePreferenceKey, themeMode.name);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: cinemaLightBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cinemaBrand,
          brightness: Brightness.light,
          primary: cinemaBrand,
          surface: cinemaLightSurface,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: cinemaLightSurface,
          iconTheme: const IconThemeData(color: cinemaBrandDark),
          titleTextStyle:
              cinemaHeaderStyle.copyWith(color: const Color(0xFF1B1E28)),
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: cinemaBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cinemaBrand,
          brightness: Brightness.dark,
          primary: cinemaBrand,
          surface: cinemaSurface,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: cinemaSurface,
          iconTheme: const IconThemeData(color: cinemaBrand),
          titleTextStyle: cinemaHeaderStyle.copyWith(color: cinemaFontWhite),
          elevation: 0,
        ),
      ),
      themeMode: _themeMode,
      home: const HomeView(),
      routes: {
        '/listing': (context) {
          final movieId = ModalRoute.of(context)?.settings.arguments as String?;
          return MovieListing(movieId: movieId ?? 'inception');
        },
        '/basket': (context) => const BasketView(),
        '/settings': (context) => SettingsView(
              themeMode: _themeMode,
              onThemeModeChanged: _setThemeMode,
            ),
      },
    );
  }
}
