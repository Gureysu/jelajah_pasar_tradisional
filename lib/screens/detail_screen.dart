// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pasar.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/kunjungan_provider.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.pasar});

  final Pasar pasar;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthProvider>();
    if (auth.isSignedIn) {
      context
          .read<KunjunganProvider>()
          .loadNotes(auth.username, widget.pasar.id);
    }
  }

  void _showFavoriteLoginPrompt() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Silakan masuk atau daftar akun terlebih dahulu untuk menambahkan favorit.',
        ),
        action: SnackBarAction(
          label: 'Masuk',
          onPressed: () => Navigator.pushNamed(context, '/signin'),
        ),
      ),
    );
  }

  bool _guardNotes() {
    if (context.read<AuthProvider>().isSignedIn) return true;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Silakan masuk atau daftar akun terlebih dahulu untuk membuat catatan kunjungan.',
        ),
        action: SnackBarAction(
          label: 'Masuk',
          onPressed: () => Navigator.pushNamed(context, '/signin'),
        ),
      ),
    );
    return false;
  }

  Future<void> _editNote({int? index, String? initialValue}) async {
    if (!_guardNotes()) return;
    final controller = TextEditingController(text: initialValue ?? '');
    final note = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(index == null ? 'Catatan Kunjungan' : 'Edit Catatan'),
        content: TextField(
          controller: controller,
          autofocus: true,
          minLines: 2,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Bagikan pengalaman Anda mengunjungi pasar ini',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (!mounted || note == null || note.isEmpty) return;

    final auth = context.read<AuthProvider>();
    final visits = context.read<KunjunganProvider>();
    if (index == null) {
      await visits.addNote(auth.username, widget.pasar.id, note);
    } else {
      await visits.updateNote(auth.username, widget.pasar.id, index, note);
    }
  }

  Future<void> _deleteNote(int index) async {
    if (!_guardNotes()) return;
    final auth = context.read<AuthProvider>();
    await context
        .read<KunjunganProvider>()
        .deleteNote(auth.username, widget.pasar.id, index);
  }

  void _showGalleryImage(String imageUrl) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.72,
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.broken_image_outlined, size: 56),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton.filledTonal(
                tooltip: 'Tutup',
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openMaps() async {
    final location = Uri.https(
      'www.google.com',
      '/maps/search/',
      {'api': '1', 'query': '${widget.pasar.nama} ${widget.pasar.lokasi}'},
    );
    final opened = await launchUrl(
      location,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Google Maps tidak dapat dibuka.')),
      );
    }
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleLarge
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final favoriteProvider = context.watch<FavoriteProvider>();
    final visits = context.watch<KunjunganProvider>();
    final notes = auth.isSignedIn ? visits.notesFor(widget.pasar.id) : [];
    final isFavorite = favoriteProvider.isFavorite(widget.pasar.id);

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                expandedHeight: 280,
                title: Text(widget.pasar.nama),
                flexibleSpace: FlexibleSpaceBar(
                  background: GestureDetector(
                    onTap: () => _showGalleryImage(widget.pasar.imageUrl),
                    child: Hero(
                      tag: 'pasar_${widget.pasar.id}',
                      child: Image.network(
                        widget.pasar.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => ColoredBox(
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                          child: const Center(
                            child: Icon(Icons.storefront, size: 56),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      Text(
                        widget.pasar.nama,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.location_on_outlined, size: 20),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              widget.pasar.lokasi,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.schedule_outlined, size: 20),
                          const SizedBox(width: 6),
                          Expanded(child: Text(widget.pasar.jamOperasional)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final buttonWidth = constraints.maxWidth < 400
                              ? constraints.maxWidth
                              : (constraints.maxWidth - 12) / 2;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              SizedBox(
                                width: buttonWidth,
                                child: OutlinedButton.icon(
                                  onPressed: _openMaps,
                                  icon: const Icon(Icons.map_outlined),
                                  label: const Text('Buka Google Maps'),
                                ),
                              ),
                              SizedBox(
                                width: buttonWidth,
                                child: FilledButton.tonalIcon(
                                  onPressed: () {
                                    if (!auth.isSignedIn) {
                                      _showFavoriteLoginPrompt();
                                      return;
                                    }
                                    favoriteProvider.toggleFavorite(
                                      auth.username,
                                      widget.pasar.id,
                                    );
                                  },
                                  icon: Icon(
                                    isFavorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isFavorite
                                        ? Theme.of(context).colorScheme.error
                                        : null,
                                  ),
                                  label: Text(
                                    isFavorite
                                        ? 'Hapus Favorit'
                                        : 'Tambah Favorit',
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      _sectionTitle(context, 'Komoditas Khas'),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: widget.pasar.komoditas
                            .map((item) => Chip(label: Text(item)))
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      _sectionTitle(context, 'Tentang Pasar'),
                      Text(widget.pasar.deskripsi),
                      const SizedBox(height: 20),
                      _sectionTitle(context, 'Sejarah'),
                      Text(widget.pasar.sejarah),
                      const SizedBox(height: 20),
                      _sectionTitle(context, 'Aktivitas Perdagangan'),
                      Text(widget.pasar.aktivitas),
                      const SizedBox(height: 20),
                      _sectionTitle(context, 'Keunikan Pasar'),
                      Text(widget.pasar.keunikan),
                      const SizedBox(height: 24),
                      _sectionTitle(context, 'Galeri Foto'),
                      const SizedBox(height: 4),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: widget.pasar.galleryUrls.length,
                          itemBuilder: (context, index) {
                            final imageUrl = widget.pasar.galleryUrls[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: GestureDetector(
                                onTap: () => _showGalleryImage(imageUrl),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: SizedBox(
                                    width: 160,
                                    height: 120,
                                    child: Image.network(
                                      imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          const ColoredBox(
                                        color: Color(0xFFE5E7EB),
                                        child: Center(
                                          child: Icon(
                                            Icons.broken_image_outlined,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          _sectionTitle(context, 'Catatan Kunjungan'),
                          FilledButton.tonalIcon(
                            onPressed: () => _editNote(),
                            icon: const Icon(Icons.add),
                            label: const Text('Tulis Catatan'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (!auth.isSignedIn)
                        const Text('Masuk untuk membuat dan mengelola catatan.')
                      else if (notes.isEmpty)
                        const Text('Belum ada catatan kunjungan.')
                      else
                        ...List.generate(notes.length, (index) {
                          return Card(
                            child: ListTile(
                              title: Text(notes[index]),
                              trailing: Wrap(
                                spacing: 0,
                                children: [
                                  IconButton(
                                    tooltip: 'Edit catatan',
                                    onPressed: () => _editNote(
                                      index: index,
                                      initialValue: notes[index],
                                    ),
                                    icon: const Icon(Icons.edit_outlined),
                                  ),
                                  IconButton(
                                    tooltip: 'Hapus catatan',
                                    onPressed: () => _deleteNote(index),
                                    icon: const Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
