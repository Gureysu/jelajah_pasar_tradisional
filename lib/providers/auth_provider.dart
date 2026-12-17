import 'dart:convert';

import 'package:encrypt/encrypt.dart' as encrypt_pkg;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// AuthProvider mengacu pada Materi PAB I Pertemuan 14 (Provider),
/// Pertemuan 22 (SharedPreferences), dan Pertemuan 23-24 (Enkripsi AES).
class AuthProvider extends ChangeNotifier {
  static const _kKeyPref = 'aes_key_base64';
  static const _kIvPref = 'aes_iv_base64';
  static const _kAccountsPref = 'encrypted_accounts_v1';
  static const _kSessionUserPref = 'session_username_v1';

  bool isSignedIn = false;
  String username = '';
  String fullName = '';
  String email = '';
  String bio = 'Penjelajah pasar tradisional Indonesia';
  String? photoBase64;
  String? errorMessage;

  Future<encrypt_pkg.Encrypter> _getEncrypter(
    SharedPreferences prefs,
  ) async {
    String? keyStr = prefs.getString(_kKeyPref);
    if (keyStr == null) {
      final generatedKey = encrypt_pkg.Key.fromSecureRandom(32);
      keyStr = generatedKey.base64;
      await prefs.setString(_kKeyPref, keyStr);
    }
    return encrypt_pkg.Encrypter(
      encrypt_pkg.AES(encrypt_pkg.Key.fromBase64(keyStr)),
    );
  }

  Future<encrypt_pkg.IV> _getIv(SharedPreferences prefs) async {
    String? ivStr = prefs.getString(_kIvPref);
    if (ivStr == null) {
      final generatedIv = encrypt_pkg.IV.fromSecureRandom(16);
      ivStr = generatedIv.base64;
      await prefs.setString(_kIvPref, ivStr);
    }
    return encrypt_pkg.IV.fromBase64(ivStr);
  }

  Future<List<Map<String, dynamic>>> _loadAccounts(
    SharedPreferences prefs,
  ) async {
    final encrypter = await _getEncrypter(prefs);
    final iv = await _getIv(prefs);
    final raw = prefs.getString(_kAccountsPref);
    if (raw == null || raw.isEmpty) {
      final demo = [
        {
          'username': encrypter.encrypt('pengunjung', iv: iv).base64,
          'fullName': encrypter.encrypt('Pengunjung Pasar', iv: iv).base64,
          'email': encrypter.encrypt('pengunjung@pasar.id', iv: iv).base64,
          'password': encrypter.encrypt('Pass123!', iv: iv).base64,
          'bio': 'Penjelajah pasar tradisional Indonesia',
        },
      ];
      await prefs.setString(_kAccountsPref, jsonEncode(demo));
      return demo;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final accounts = await _loadAccounts(prefs);
    final savedUsername = prefs.getString(_kSessionUserPref);
    if (savedUsername != null && savedUsername.isNotEmpty) {
      final encrypter = await _getEncrypter(prefs);
      final iv = await _getIv(prefs);
      for (final acc in accounts) {
        try {
          final decUser =
              encrypter.decrypt64(acc['username'] as String, iv: iv);
          if (decUser == savedUsername) {
            isSignedIn = true;
            username = decUser;
            fullName = encrypter.decrypt64(acc['fullName'] as String, iv: iv);
            email = encrypter.decrypt64(acc['email'] as String, iv: iv);
            bio = (acc['bio'] as String?) ??
                'Penjelajah pasar tradisional Indonesia';
            photoBase64 = prefs.getString('profile_photo_$username');
            break;
          }
        } catch (_) {
          // Lewati entri yang tidak valid
        }
      }
    }
    notifyListeners();
  }

  Future<bool> signUp({
    required String fullName,
    required String username,
    required String email,
    required String password,
  }) async {
    errorMessage = null;
    final prefs = await SharedPreferences.getInstance();
    final encrypter = await _getEncrypter(prefs);
    final iv = await _getIv(prefs);
    final accounts = await _loadAccounts(prefs);

    final trimmedUser = username.trim().toLowerCase();
    for (final acc in accounts) {
      try {
        final existingUser =
            encrypter.decrypt64(acc['username'] as String, iv: iv);
        if (existingUser.toLowerCase() == trimmedUser) {
          errorMessage = 'Nama pengguna sudah terdaftar.';
          notifyListeners();
          return false;
        }
      } catch (_) {}
    }

    accounts.add({
      'username': encrypter.encrypt(trimmedUser, iv: iv).base64,
      'fullName': encrypter.encrypt(fullName.trim(), iv: iv).base64,
      'email': encrypter.encrypt(email.trim(), iv: iv).base64,
      'password': encrypter.encrypt(password, iv: iv).base64,
      'bio': 'Penjelajah pasar tradisional Indonesia',
    });

    await prefs.setString(_kAccountsPref, jsonEncode(accounts));
    notifyListeners();
    return true;
  }

  Future<bool> signIn({
    required String username,
    required String password,
  }) async {
    errorMessage = null;
    final prefs = await SharedPreferences.getInstance();
    final encrypter = await _getEncrypter(prefs);
    final iv = await _getIv(prefs);
    final accounts = await _loadAccounts(prefs);

    final inputUser = username.trim().toLowerCase();
    for (final acc in accounts) {
      try {
        final decUser = encrypter.decrypt64(acc['username'] as String, iv: iv);
        final decPass = encrypter.decrypt64(acc['password'] as String, iv: iv);
        if (decUser.toLowerCase() == inputUser && decPass == password) {
          isSignedIn = true;
          this.username = decUser;
          fullName = encrypter.decrypt64(acc['fullName'] as String, iv: iv);
          email = encrypter.decrypt64(acc['email'] as String, iv: iv);
          bio = (acc['bio'] as String?) ??
              'Penjelajah pasar tradisional Indonesia';
          photoBase64 = prefs.getString('profile_photo_${this.username}');
          await prefs.setString(_kSessionUserPref, this.username);
          notifyListeners();
          return true;
        }
      } catch (_) {}
    }

    errorMessage = 'Nama pengguna atau kata sandi salah.';
    notifyListeners();
    return false;
  }

  Future<void> updateProfile({
    required String newFullName,
    required String newEmail,
    required String newBio,
  }) async {
    if (!isSignedIn) return;
    final prefs = await SharedPreferences.getInstance();
    final encrypter = await _getEncrypter(prefs);
    final iv = await _getIv(prefs);
    final accounts = await _loadAccounts(prefs);

    for (final acc in accounts) {
      try {
        final decUser = encrypter.decrypt64(acc['username'] as String, iv: iv);
        if (decUser == username) {
          acc['fullName'] =
              encrypter.encrypt(newFullName.trim(), iv: iv).base64;
          acc['email'] = encrypter.encrypt(newEmail.trim(), iv: iv).base64;
          acc['bio'] = newBio.trim();
          break;
        }
      } catch (_) {}
    }

    await prefs.setString(_kAccountsPref, jsonEncode(accounts));
    fullName = newFullName.trim();
    email = newEmail.trim();
    bio = newBio.trim();
    notifyListeners();
  }

  Future<void> updateProfilePhoto(String base64Image) async {
    final prefs = await SharedPreferences.getInstance();
    final key = isSignedIn ? 'profile_photo_$username' : 'profile_photo_guest';
    await prefs.setString(key, base64Image);
    photoBase64 = base64Image;
    notifyListeners();
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSessionUserPref);
    isSignedIn = false;
    username = '';
    fullName = '';
    email = '';
    bio = 'Penjelajah pasar tradisional Indonesia';
    photoBase64 = null;
    errorMessage = null;
    notifyListeners();
  }
}
