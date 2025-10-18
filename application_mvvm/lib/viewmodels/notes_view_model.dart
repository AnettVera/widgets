import 'package:flutter/foundation.dart';
import '../models/note.dart';


class NotesViewModel extends ChangeNotifier {
  final List<Note> _notes = <Note>[];

  List<Note> get notes => List.unmodifiable(_notes);

  List<Note> getNotes() => List.unmodifiable(_notes);


  bool addNote(String title, String content) {
    final t = title.trim();
    final c = content.trim();

    if (t.isEmpty && c.isEmpty) return false;

    final note = Note(title: t, content: c);
    _notes.add(note);
    notifyListeners(); 
    return true;
  }

  int get count => _notes.length;
}