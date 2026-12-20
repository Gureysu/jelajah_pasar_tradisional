// ignore: deprecated_member_use
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/pasar_data.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/app_bottom_navigation.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final favorites = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pasar Favorit'),
        actions: [
          IconButton(
            tooltip: 'Cari pasar',
            onPressed: () => Navigator.pushNamed(context, '/search'),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 2),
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
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.favorite_border,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'Belum ada pasar favorit',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text(
                'Tekan ikon hati pada pasar untuk menyimpannya di sini.',
                textAlign: TextAlign.center,
              ),
            ],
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
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(
                        width: 72,
                        height: 72,
                        child: Icon(Icons.storefront_outlined),
                      ),
                    ),
                  ),
                  title: Text(pasar.nama),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${pasar.lokasi}\n${pasar.jamOperasional}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    tooltip: 'Hapus favorit',
                    icon: Icon(
                      Icons.favorite,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    onPressed: () async {
                      await context.read<FavoriteProvider>().toggleFavorite(
                            pasar.id,
                          );
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text('${pasar.nama} dihapus dari favorit'),
                            action: SnackBarAction(
                              label: 'Batal',
                              onPressed: () => unawaited(
                                context.read<FavoriteProvider>().toggleFavorite(
                                      pasar.id,
                                    ),
                              ),
                            ),
                          ),
                        );
                    },
                  ),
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
