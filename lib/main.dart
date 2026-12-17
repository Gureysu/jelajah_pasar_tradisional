import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/favorite_provider.dart';
import 'providers/pasar_provider.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authProvider = AuthProvider();
  final pasarProvider = PasarProvider();
  final favoriteProvider = FavoriteProvider();

  await authProvider.loadSession();

  runApp(
    JelajahPasarApp(
      authProvider: authProvider,
      pasarProvider: pasarProvider,
      favoriteProvider: favoriteProvider,
    ),
  );
}

class JelajahPasarApp extends StatelessWidget {
  const JelajahPasarApp({
    super.key,
    required this.authProvider,
    required this.pasarProvider,
    required this.favoriteProvider,
  });

  final AuthProvider authProvider;
  final PasarProvider pasarProvider;
  final FavoriteProvider favoriteProvider;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider.value(value: pasarProvider),
        ChangeNotifierProvider.value(value: favoriteProvider),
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
          '/': (_) => const AuthLandingScreen(),
          '/signin': (_) => const SignInScreen(),
          '/signup': (_) => const SignUpScreen(),
        },
      ),
    );
  }
}

class AuthLandingScreen extends StatelessWidget {
  const AuthLandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.isSignedIn) return const SignInScreen();
    return const SignedInScreen();
  }
}

class SignedInScreen extends StatelessWidget {
  const SignedInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Jelajah Pasar Tradisional')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified_user_outlined, size: 56),
              const SizedBox(height: 16),
              Text(
                'Berhasil masuk, ${auth.fullName}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(auth.email),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: auth.signOut,
                icon: const Icon(Icons.logout),
                label: const Text('Keluar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
