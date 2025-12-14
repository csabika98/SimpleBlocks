import 'package:flutter/foundation.dart';
import '../models/note.dart';
import '../services/storage_service.dart';

class NotesProvider extends ChangeNotifier {
  final StorageService _storageService;
  List<Note> _notes = [];

  NotesProvider(this._storageService) {
    loadNotes();
  }

  List<Note> get notes => _notes;

  void loadNotes() {
    _notes = _storageService.getAllNotes();
    notifyListeners();
  }

  Future<void> createNote({String title = 'Untitled', String content = ''}) async {
    final note = Note(title: title, content: content);
    await _storageService.saveNote(note);
    loadNotes();
  }

  Future<void> updateNote(Note note) async {
    await _storageService.saveNote(note);
    loadNotes();
  }

  Future<void> deleteNote(String id) async {
    await _storageService.deleteNote(id);
    loadNotes();
  }

  Note? getNote(String id) {
    return _storageService.getNote(id);
  }
}
