// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/pasar_data.dart';
import '../models/pasar.dart';
import '../providers/auth_provider.dart';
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
    final filteredPasar = daftarPasar.where((pasar) {
      final query = _query.toLowerCase();
      return pasar.nama.toLowerCase().contains(query) ||
          pasar.lokasi.toLowerCase().contains(query);
    }).toList();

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
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Temukan pasar tradisional di Indonesia',
                      style: Theme.of(context).textTheme.headlineSmall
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
                  ],
                ),
              ),
              Expanded(
                child: filteredPasar.isEmpty
                    ? const Center(child: Text('Pasar tidak ditemukan.'))
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                        itemCount: filteredPasar.length,
                        itemBuilder: (context, index) {
                          final pasar = filteredPasar[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: PasarCard(
                              pasar: pasar,
                              onTap: () => _openDetail(pasar),
                            ),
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
