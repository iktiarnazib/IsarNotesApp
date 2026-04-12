import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notesapp2/models/note_database.dart';
import 'package:notesapp2/pages/intro_page.dart';
import 'package:notesapp2/pages/notes_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //initialize isar database
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
      routes: {'notesPage': (context) => const NotesPage()},
    );
  }
}
