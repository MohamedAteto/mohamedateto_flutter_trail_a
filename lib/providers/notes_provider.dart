import 'package:flutter/foundation.dart';
import 'package:mohamedateto_flutter_trail_a/models/notes_model.dart';
import 'package:mohamedateto_flutter_trail_a/services/notes_services.dart';

class NotesProvider extends ChangeNotifier {
  NotesList? notes;

  Future<void> getNotes() async {
    notes = await NotesServices.getNotes();
    notifyListeners();
  }

  Future<void> addNote({
    required String title,
    required String description,
  }) async {
    await NotesServices.addNote(title: title, description: description);
    await getNotes();
  }

  Future<void> deleteNote({required int id}) async {
    await NotesServices.deleteNote(id: id);
    await getNotes();
  }
}
