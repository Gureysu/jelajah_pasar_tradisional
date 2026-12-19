// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/kunjungan_provider.dart';
import 'providers/pasar_provider.dart';
import 'screens/favorite_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();
  final pasarProvider = PasarProvider();
  final favoriteProvider = FavoriteProvider();
  final kunjunganProvider = KunjunganProvider();

  await authProvider.loadSession();
  if (authProvider.isSignedIn) {
    await favoriteProvider.loadFavorites(authProvider.username);
  }

  runApp(
    JelajahPasarApp(
      authProvider: authProvider,
      pasarProvider: pasarProvider,
      favoriteProvider: favoriteProvider,
      kunjunganProvider: kunjunganProvider,
    ),
  );
}

class JelajahPasarApp extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: pasarProvider),
        ChangeNotifierProvider.value(value: favoriteProvider),
        ChangeNotifierProvider.value(value: kunjunganProvider),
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
          '/profile': (_) => const ProfileScreen(),
          '/signin': (_) => const SignInScreen(),
          '/signup': (_) => const SignUpScreen(),
        },
      ),
    );
  }
}
