// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pasar.dart';
import '../providers/pasar_provider.dart';
import '../widgets/app_bottom_navigation.dart';
import '../widgets/pasar_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
    final pasarProvider = context.watch<PasarProvider>();
    final filteredPasar = pasarProvider.filterPasar();

    return Scaffold(
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 0),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 600;
              final isTablet =
                  constraints.maxWidth >= 600 && constraints.maxWidth < 900;

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      isMobile ? 12 : 16,
                      isMobile ? 12 : 16,
                      isMobile ? 12 : 16,
                      8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                  onSelected: (selected) =>
                                      pasarProvider.toggleKategori(
                                    kategori,
                                    selected,
                                  ),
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
                                    },
                                    icon: const Icon(Icons.filter_alt_off),
                                    label: const Text('Reset Filter'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : GridView.builder(
                            padding: EdgeInsets.fromLTRB(
                              isMobile ? 12 : 16,
                              8,
                              isMobile ? 12 : 16,
                              20,
                            ),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio:
                                  isMobile ? 0.86 : (isTablet ? 0.78 : 0.82),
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
              );
            },
          ),
        ),
      ),
    );
  }
}
