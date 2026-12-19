import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  Set<String> _favoriteIds = {};
  String? _loadedUsername;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  String? get loadedUsername => _loadedUsername;

  bool isFavorite(String pasarId) => _favoriteIds.contains(pasarId);

  Future<void> loadFavorites(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey(username));
    final savedIds = raw == null
        ? <String>{}
        : (jsonDecode(raw) as List<dynamic>).cast<String>().toSet();
    _favoriteIds = savedIds;
    _loadedUsername = username;
    notifyListeners();
  }

  Future<void> toggleFavorite(String username, String pasarId) async {
    if (_loadedUsername != username) {
      await loadFavorites(username);
    }
    if (!_favoriteIds.add(pasarId)) {
      _favoriteIds.remove(pasarId);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey(username),
      jsonEncode(_favoriteIds.toList()),
    );
    notifyListeners();
  }

  void clear() {
    _favoriteIds = {};
    _loadedUsername = null;
    notifyListeners();
  }

  String _storageKey(String username) => 'favorite_pasars_$username';
}
