import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KunjunganProvider extends ChangeNotifier {
  String? _loadedUsername;
  String? _loadedPasarId;
  List<String> _notes = [];

  List<String> notesFor(String pasarId) {
    if (_loadedPasarId != pasarId) return const [];
    return List.unmodifiable(_notes);
  }

  Future<int> countNotes(String username) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey(username));
    if (raw == null) return 0;
    final allNotes = jsonDecode(raw) as Map<String, dynamic>;
    return allNotes.values.fold<int>(
      0,
      (total, notes) => total + (notes as List<dynamic>).length,
    );
  }

  Future<void> loadNotes(String username, String pasarId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey(username));
    final allNotes = raw == null
        ? <String, dynamic>{}
        : jsonDecode(raw) as Map<String, dynamic>;
    final pasarNotes = allNotes[pasarId];
    _notes =
        pasarNotes == null ? [] : (pasarNotes as List<dynamic>).cast<String>();
    _loadedUsername = username;
    _loadedPasarId = pasarId;
    notifyListeners();
  }

  Future<void> addNote(String username, String pasarId, String note) async {
    await _ensureLoaded(username, pasarId);
    _notes.add(note);
    await _save(username, pasarId);
  }

  Future<void> updateNote(
    String username,
    String pasarId,
    int index,
    String note,
  ) async {
    await _ensureLoaded(username, pasarId);
    if (index < 0 || index >= _notes.length) return;
    _notes[index] = note;
    await _save(username, pasarId);
  }

  Future<void> deleteNote(String username, String pasarId, int index) async {
    await _ensureLoaded(username, pasarId);
    if (index < 0 || index >= _notes.length) return;
    _notes.removeAt(index);
    await _save(username, pasarId);
  }

  void clear() {
    _loadedUsername = null;
    _loadedPasarId = null;
    _notes = [];
    notifyListeners();
  }

  Future<void> _ensureLoaded(String username, String pasarId) async {
    if (_loadedUsername != username || _loadedPasarId != pasarId) {
      await loadNotes(username, pasarId);
    }
  }

  Future<void> _save(String username, String pasarId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey(username));
    final allNotes = raw == null
        ? <String, dynamic>{}
        : jsonDecode(raw) as Map<String, dynamic>;
    allNotes[pasarId] = _notes;
    await prefs.setString(_storageKey(username), jsonEncode(allNotes));
    notifyListeners();
  }

  String _storageKey(String username) => 'kunjungan_notes_$username';
}
