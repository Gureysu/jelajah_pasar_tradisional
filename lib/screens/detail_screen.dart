// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pasar.dart';
import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/pasar_provider.dart';

import 'package:url_launcher/url_launcher.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.pasar});

  final Pasar pasar;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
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

  Future<void> _editNote({CatatanKunjungan? note}) async {
    if (!_guardNotes()) return;
    final auth = context.read<AuthProvider>();
    final updatedNote = await showDialog<CatatanKunjungan>(
      context: context,
      builder: (context) => _CatatanFormDialog(
        pasarId: widget.pasar.id,
        penulis: auth.username,
        catatan: note,
      ),
    );
    if (!mounted || updatedNote == null) return;

    final provider = context.read<PasarProvider>();
    if (note == null) {
      await provider.tambahCatatan(updatedNote);
    } else {
      await provider.ubahCatatan(updatedNote);
    }
  }

  Future<void> _deleteNote(CatatanKunjungan note) async {
    if (!_guardNotes()) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus catatan?'),
        content: const Text('Catatan kunjungan ini akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await context.read<PasarProvider>().hapusCatatan(note.id);
    }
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
    final location = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': '${widget.pasar.nama} ${widget.pasar.lokasi}',
    });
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
    final pasarProvider = context.watch<PasarProvider>();
    final notes = auth.isSignedIn
        ? pasarProvider.getCatatanByPasar(widget.pasar.id)
        : <CatatanKunjungan>[];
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
                automaticallyImplyLeading: false,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: IconButton.filledTonal(
                    tooltip: 'Kembali',
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                ),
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
                  delegate: SliverChildListDelegate([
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
                        final note = notes[index];
                        return Card(
                          child: ListTile(
                            title: Text(note.judul),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(note.isi),
                                const SizedBox(height: 6),
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  spacing: 8,
                                  children: [
                                    ...List.generate(
                                      5,
                                      (starIndex) => Icon(
                                        starIndex < note.rating
                                            ? Icons.star
                                            : Icons.star_border,
                                        size: 16,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                      ),
                                    ),
                                    Text(
                                      '${note.tanggal.toLocal().toString().substring(0, 10)} · ${note.penulis}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            isThreeLine: true,
                            trailing: Wrap(
                              spacing: 0,
                              children: [
                                IconButton(
                                  tooltip: 'Edit catatan',
                                  onPressed: () => _editNote(note: note),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                                IconButton(
                                  tooltip: 'Hapus catatan',
                                  onPressed: () => _deleteNote(note),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    const SizedBox(height: 24),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CatatanFormDialog extends StatefulWidget {
  const _CatatanFormDialog({
    required this.pasarId,
    required this.penulis,
    this.catatan,
  });

  final String pasarId;
  final String penulis;
  final CatatanKunjungan? catatan;

  @override
  State<_CatatanFormDialog> createState() => _CatatanFormDialogState();
}

class _CatatanFormDialogState extends State<_CatatanFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late int _rating;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.catatan?.judul ?? '');
    _bodyController = TextEditingController(text: widget.catatan?.isi ?? '');
    _rating = widget.catatan?.rating ?? 5;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final oldNote = widget.catatan;
    Navigator.pop(
      context,
      CatatanKunjungan(
        id: oldNote?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        pasarId: widget.pasarId,
        judul: _titleController.text.trim(),
        isi: _bodyController.text.trim(),
        tanggal: oldNote?.tanggal ?? DateTime.now(),
        rating: _rating.clamp(1, 5).toInt(),
        penulis: oldNote?.penulis ?? widget.penulis,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = screenWidth < 600;
    final dialogWidth = isMobile ? screenWidth - 10 : 560.0;

    return AlertDialog(
      title: Text(
        widget.catatan == null ? 'Catatan Kunjungan' : 'Edit Catatan',
      ),
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 5 : 40,
        vertical: 24,
      ),
      constraints: BoxConstraints(
        minWidth: dialogWidth,
        maxWidth: dialogWidth,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Judul'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Judul wajib diisi'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _bodyController,
                minLines: 3,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Isi catatan',
                  alignLabelWithHint: true,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Isi catatan wajib diisi'
                    : null,
              ),
              const SizedBox(height: 16),
              Text('Rating: $_rating dari 5'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  5,
                  (index) => IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'Beri rating ${index + 1}',
                    onPressed: () => setState(() => _rating = index + 1),
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _save, child: const Text('Simpan')),
      ],
    );
  }
}
