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
  TextEditingController textController2 = TextEditingController();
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
  void onEditPressed(int id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('edit your note'),
          content: TextField(
            controller: textController2,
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
                ref
                    .read(noteProvider.notifier)
                    .updateNote(id, textController2.text);
                Navigator.pop(context);
                textController2.clear();
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }

  //delete a note
  void onDeletePressed(int id, String note) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete the note?'),
          content: Text("Are you sure you want to delete the '$note' note?"),
          actions: [
            //Cancel button
            MaterialButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),

            //yes button
            MaterialButton(
              onPressed: () {
                ref.read(noteProvider.notifier).deleteNote(id);
                Navigator.pop(context);
              },
              child: Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    //read the notes
    final notes = ref.watch(noteProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Notes'), centerTitle: true),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text(notes[index].text!),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                //update button
                IconButton(
                  onPressed: () {
                    onEditPressed(notes[index].id);
                  },
                  icon: Icon(Icons.edit),
                ),
                //delete button
                IconButton(
                  onPressed: () {
                    onDeletePressed(notes[index].id, notes[index].text!);
                  },
                  icon: Icon(Icons.delete),
                ),
              ],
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
