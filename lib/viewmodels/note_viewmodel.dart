import 'package:flutter/material.dart';
import 'package:notes_app_subabase/models/note_model.dart';
import 'package:notes_app_subabase/services/supabase_service.dart';

class NoteViewmodel extends ChangeNotifier {
  final SupabaseService _service = SupabaseService();

  List<Note> notes = [];
  bool isLoading = false;

  Future<void> fetchNotes() async {
    isLoading = true;
    notifyListeners();
    notes = await _service.getNotes();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addNote(String title, String content) async {
    await _service.addNote(title, content);
    await fetchNotes();
  }

  Future<void> deleteNote(String id) async {
    await _service.deleteNote(id);
    await fetchNotes();
  }
}
