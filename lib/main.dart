// ignore: deprecated_member_use
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/kunjungan_provider.dart';
import 'providers/pasar_provider.dart';
import 'screens/favorite_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();
  final pasarProvider = PasarProvider();
  final favoriteProvider = FavoriteProvider();
  final kunjunganProvider = KunjunganProvider();

  await authProvider.loadSession();
  final scope = authProvider.isSignedIn ? authProvider.username : 'guest';
  await favoriteProvider.loadFavorites(scope);
  await pasarProvider.loadData(scope);

  runApp(
    JelajahPasarApp(
      authProvider: authProvider,
      pasarProvider: pasarProvider,
      favoriteProvider: favoriteProvider,
      kunjunganProvider: kunjunganProvider,
    ),
  );
}

class JelajahPasarApp extends StatefulWidget {
  const JelajahPasarApp({
    super.key,
    required this.authProvider,
    required this.pasarProvider,
    required this.favoriteProvider,
    required this.kunjunganProvider,
  });

  final AuthProvider authProvider;
  final PasarProvider pasarProvider;
  final FavoriteProvider favoriteProvider;
  final KunjunganProvider kunjunganProvider;

  @override
  State<JelajahPasarApp> createState() => _JelajahPasarAppState();
}

class _JelajahPasarAppState extends State<JelajahPasarApp> {
  late String _loadedScope;

  @override
  void initState() {
    super.initState();
    _loadedScope = _scopeFor(widget.authProvider);
    widget.authProvider.addListener(_handleAuthChange);
  }

  @override
  void didUpdateWidget(covariant JelajahPasarApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.authProvider != widget.authProvider) {
      oldWidget.authProvider.removeListener(_handleAuthChange);
      _loadedScope = _scopeFor(widget.authProvider);
      widget.authProvider.addListener(_handleAuthChange);
    }
  }

  @override
  void dispose() {
    widget.authProvider.removeListener(_handleAuthChange);
    super.dispose();
  }

  String _scopeFor(AuthProvider auth) =>
      auth.isSignedIn ? auth.username : 'guest';

  void _handleAuthChange() {
    final scope = _scopeFor(widget.authProvider);
    if (scope == _loadedScope) return;
    _loadedScope = scope;
    unawaited(widget.favoriteProvider.loadFavorites(scope));
    unawaited(widget.pasarProvider.loadData(scope));
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: widget.authProvider),
        ChangeNotifierProvider.value(value: widget.pasarProvider),
        ChangeNotifierProvider.value(value: widget.favoriteProvider),
        ChangeNotifierProvider.value(value: widget.kunjunganProvider),
      ],
      child: MaterialApp(
        title: 'Jelajah Pasar Tradisional',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0F766E),
            secondary: const Color(0xFFEA580C),
          ),
          inputDecorationTheme: const InputDecorationTheme(
            border: OutlineInputBorder(),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const HomeScreen(),
          '/favorites': (_) => const FavoriteScreen(),
          '/search': (_) => const SearchScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/signin': (_) => const SignInScreen(),
          '/signup': (_) => const SignUpScreen(),
        },
      ),
    );
  }
}
