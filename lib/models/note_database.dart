import 'package:isar/isar.dart';
import 'package:notesapp2/models/note.dart';
import 'package:path_provider/path_provider.dart';

class NoteDatabase {
  static late Isar isar;

  //Initialize Database
  static Future<void> initialize() async {
    final dir = await getApplicationCacheDirectory();
    final isar = await Isar.open([NoteSchema], directory: dir.path);
  }

  //list of notes
  final List<Note> currentNotes = [];

  //Create - a note and save to db

  //read - notes from db

  //update - a note in db

  //delete - a note from inside db
}
