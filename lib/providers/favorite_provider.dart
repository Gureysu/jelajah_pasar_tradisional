import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  Set<String> _favoriteIds = {};
  String _loadedScope = 'guest';
  int _loadVersion = 0;

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  String get loadedScope => _loadedScope;

  bool isFavorite(String pasarId) => _favoriteIds.contains(pasarId);

  Future<void> loadFavorites([String scope = 'guest']) async {
    final version = ++_loadVersion;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey(scope));
    final savedIds = raw == null
        ? <String>{}
        : (jsonDecode(raw) as List<dynamic>).cast<String>().toSet();
    if (version != _loadVersion) return;
    _favoriteIds = savedIds;
    _loadedScope = scope;
    notifyListeners();
  }

  Future<void> toggleFavorite(String pasarId, [String? legacyPasarId]) async {
    final scope = legacyPasarId == null ? _loadedScope : pasarId;
    final id = legacyPasarId ?? pasarId;
    if (_loadedScope != scope) {
      await loadFavorites(scope);
    }
    if (!_favoriteIds.add(id)) {
      _favoriteIds.remove(id);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey(scope),
      jsonEncode(_favoriteIds.toList()),
    );
    notifyListeners();
  }

  void clear() {
    _favoriteIds = {};
    _loadedScope = 'guest';
    notifyListeners();
  }

  String _storageKey(String scope) => 'favorite_pasar_ids_$scope';
}
