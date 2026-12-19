// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/pasar_data.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final favorites = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Pasar Favorit')),
      body: !auth.isSignedIn
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Masuk untuk melihat daftar pasar favorit Anda.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: () => Navigator.pushNamed(context, '/signin'),
                      child: const Text('Masuk'),
                    ),
                  ],
                ),
              ),
            )
          : _FavoriteList(favoriteIds: favorites.favoriteIds),
    );
  }
}

class _FavoriteList extends StatelessWidget {
  const _FavoriteList({required this.favoriteIds});

  final Set<String> favoriteIds;

  @override
  Widget build(BuildContext context) {
    final filteredPasar =
        daftarPasar.where((pasar) => favoriteIds.contains(pasar.id)).toList();
    if (filteredPasar.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Belum ada pasar favorit. Tambahkan pasar melalui tombol hati.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredPasar.length,
          itemBuilder: (context, index) {
            final pasar = filteredPasar[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      pasar.imageUrl,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(
                        width: 64,
                        height: 64,
                        child: Icon(Icons.storefront_outlined),
                      ),
                    ),
                  ),
                  title: Text(pasar.nama),
                  subtitle: Text(pasar.lokasi),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => DetailScreen(pasar: pasar),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
