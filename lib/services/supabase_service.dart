import 'package:notes_app_subabase/models/note_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final client = Supabase.instance.client;

  Future<List<Note>> getNotes() async {
    final response = await client.from('notes').select();

    return (response as List).map((e) => Note.fromJson(e)).toList();
  }

  Future<void> addNote(String title, String content) async {
    await client.from('notes').insert({'title': title, 'content': content});
  }

  Future<void> deleteNote(String id) async {
    await client.from('notes').delete().eq('id', id);
  }
}
