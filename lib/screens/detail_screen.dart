// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pasar.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/kunjungan_provider.dart';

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

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final favoriteProvider = context.watch<FavoriteProvider>();
    final visits = context.watch<KunjunganProvider>();
    final notes = auth.isSignedIn ? visits.notesFor(widget.pasar.id) : [];
    final isFavorite = favoriteProvider.isFavorite(widget.pasar.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pasar.nama),
        actions: [
          IconButton(
            tooltip: isFavorite ? 'Hapus favorit' : 'Tambah favorit',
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
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    widget.pasar.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const ColoredBox(
                      color: Color(0xFFE5E7EB),
                      child: Center(
                        child: Icon(Icons.storefront_outlined, size: 56),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                widget.pasar.nama,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                widget.pasar.lokasi,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 24),
              Text('Galeri Foto', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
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
                              errorBuilder: (_, __, ___) => const ColoredBox(
                                color: Color(0xFFE5E7EB),
                                child: Center(
                                  child: Icon(Icons.broken_image_outlined),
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
              const SizedBox(height: 24),
              Text('Deskripsi', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(widget.pasar.deskripsi),
              const SizedBox(height: 20),
              Text('Sejarah', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(widget.pasar.sejarah),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Catatan Kunjungan',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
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
            ],
          ),
        ),
      ),
    );
  }
}
