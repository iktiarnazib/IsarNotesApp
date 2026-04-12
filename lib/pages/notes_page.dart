import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notesapp2/models/note_database.dart';

class NotesPage extends ConsumerStatefulWidget {
  const NotesPage({super.key});

  @override
  ConsumerState<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends ConsumerState<NotesPage> {
  TextEditingController textController = TextEditingController();
  //create a note
  void onActionButtonPressed() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add a note'),
          content: TextField(
            controller: textController,
            autofocus: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            //Cancel Button
            MaterialButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),

            //Save Button
            MaterialButton(
              onPressed: () {
                ref.read(noteProvider.notifier).addNote(textController.text);
                Navigator.pop(context);
                textController.clear();
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  //update a note

  //delete a note

  @override
  Widget build(BuildContext context) {
    //read the notes
    final notes = ref.watch(noteProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Notes'), centerTitle: true),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              tileColor: Colors.grey.shade200,
              leading: Title(
                color: Colors.black,
                child: Text(notes[index].text!, style: TextStyle(fontSize: 14)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(20.0),
        child: FloatingActionButton(
          onPressed: onActionButtonPressed,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
