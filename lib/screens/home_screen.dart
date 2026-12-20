// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pasar.dart';
import '../providers/auth_provider.dart';
import '../providers/pasar_provider.dart';
import '../widgets/pasar_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(Pasar pasar) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(pasar: pasar),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final pasarProvider = context.watch<PasarProvider>();
    final filteredPasar = pasarProvider.filterPasar(query: _query);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajah Pasar'),
        actions: [
          IconButton(
            tooltip: 'Favorit',
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
            icon: const Icon(Icons.favorite_outline),
          ),
          IconButton(
            tooltip: auth.isSignedIn ? 'Profil' : 'Masuk',
            onPressed: () => Navigator.pushNamed(
              context,
              auth.isSignedIn ? '/profile' : '/signin',
            ),
            icon: Icon(auth.isSignedIn ? Icons.person_outline : Icons.login),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Temukan pasar tradisional di Indonesia',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                      decoration: const InputDecoration(
                        hintText: 'Cari nama pasar atau lokasi',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Wilayah',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: daftarPulau.map((wilayah) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(wilayah),
                              selected:
                                  pasarProvider.wilayahTerpilih == wilayah,
                              onSelected: (_) =>
                                  pasarProvider.selectWilayah(wilayah),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Kategori',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: daftarKategori.map((kategori) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              label: Text(kategori),
                              selected: pasarProvider.kategoriTerpilih
                                  .contains(kategori),
                              onSelected: (selected) => pasarProvider
                                  .toggleKategori(kategori, selected),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filteredPasar.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.search_off, size: 48),
                              const SizedBox(height: 12),
                              const Text(
                                'Pasar tidak ditemukan. Coba ubah atau reset filter.',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                onPressed: () {
                                  pasarProvider.resetFilter();
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                                icon: const Icon(Icons.filter_alt_off),
                                label: const Text('Reset Filter'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 340,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: filteredPasar.length,
                        itemBuilder: (context, index) {
                          final pasar = filteredPasar[index];
                          return PasarCard(
                            pasar: pasar,
                            onTap: () => _openDetail(pasar),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
