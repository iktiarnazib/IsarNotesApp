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
  Future<void> addNote(String textFromUser) async {
    //create a new note object
    final newNote = Note()..text = textFromUser;

    //save to db
    await isar.writeTxn(() => isar.notes.put(newNote));

    //re-read from db
  }

  //read - notes from db

  //update - a note in db

  //delete - a note from inside db
}

//video 3:25 hours.
