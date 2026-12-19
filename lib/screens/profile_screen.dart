import 'dart:convert';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/kunjungan_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _imagePicker = ImagePicker();
  bool _isPickingPhoto = false;

  Future<void> _signOut() async {
    final auth = context.read<AuthProvider>();
    await auth.signOut();
    if (!mounted) return;
    context.read<FavoriteProvider>().clear();
    context.read<KunjunganProvider>().clear();
    Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
  }

  Future<void> _pickPhoto() async {
    setState(() => _isPickingPhoto = true);
    try {
      final picked = await _imagePicker.pickImage(source: ImageSource.camera);
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (!mounted) return;
      await context
          .read<AuthProvider>()
          .updateProfilePhoto(base64Encode(bytes));
    } finally {
      if (mounted) setState(() => _isPickingPhoto = false);
    }
  }

  Future<void> _editProfile(AuthProvider auth) async {
    final nameController = TextEditingController(text: auth.fullName);
    final emailController = TextEditingController(text: auth.email);
    final bioController = TextEditingController(text: auth.bio);
    final formKey = GlobalKey<FormState>();

    final updates = await showDialog<List<String>>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profil'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nama lengkap'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Nama wajib diisi'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) => value == null ||
                          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())
                      ? 'Masukkan email yang valid'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: bioController,
                  minLines: 2,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Bio'),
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
          FilledButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              Navigator.pop(context, [
                nameController.text,
                emailController.text,
                bioController.text,
              ]);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    nameController.dispose();
    emailController.dispose();
    bioController.dispose();

    if (!mounted || updates == null) return;
    await context.read<AuthProvider>().updateProfile(
          newFullName: updates[0],
          newEmail: updates[1],
          newBio: updates[2],
        );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.isSignedIn) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profil')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.account_circle_outlined, size: 64),
                const SizedBox(height: 16),
                const Text(
                  'Masuk untuk melihat dan mengelola profil Anda.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.pushNamed(context, '/signin'),
                  child: const Text('Masuk'),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  child: const Text('Buat akun'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final photo = auth.photoBase64 == null
        ? null
        : MemoryImage(base64Decode(auth.photoBase64!));
    final initials =
        auth.fullName.isEmpty ? '?' : auth.fullName[0].toUpperCase();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CircleAvatar(
                        radius: 52,
                        backgroundImage: photo,
                        child: photo == null
                            ? Text(
                                initials,
                                style:
                                    Theme.of(context).textTheme.headlineMedium,
                              )
                            : null,
                      ),
                      Positioned(
                        right: -2,
                        bottom: 0,
                        child: IconButton.filled(
                          tooltip: 'Ambil foto profil',
                          onPressed: _isPickingPhoto ? null : _pickPhoto,
                          icon: _isPickingPhoto
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.camera_alt_outlined),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  auth.fullName,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '@${auth.username}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(auth.email, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text(
                  auth.bio,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _ProfileCount(
                        icon: Icons.favorite_outline,
                        label: 'Favorit',
                        count: context
                            .watch<FavoriteProvider>()
                            .favoriteIds
                            .length,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FutureBuilder<int>(
                        future: context
                            .read<KunjunganProvider>()
                            .countNotes(auth.username),
                        builder: (context, snapshot) {
                          return _ProfileCount(
                            icon: Icons.sticky_note_2_outlined,
                            label: 'Catatan',
                            count: snapshot.data,
                            isLoading: snapshot.connectionState ==
                                ConnectionState.waiting,
                            hasError: snapshot.hasError,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => _editProfile(auth),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Profil'),
                ),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(
                  onPressed: _signOut,
                  icon: const Icon(Icons.logout),
                  label: const Text('Keluar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileCount extends StatelessWidget {
  const _ProfileCount({
    required this.icon,
    required this.label,
    this.count,
    this.isLoading = false,
    this.hasError = false,
  });

  final IconData icon;
  final String label;
  final int? count;
  final bool isLoading;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final value = hasError
        ? '!'
        : isLoading
            ? '…'
            : '${count ?? 0}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}
