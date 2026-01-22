import 'package:flutter/material.dart';
import '../models/note_dialog.dart';
import 'list_of_notes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notas"),
        automaticallyImplyLeading: false,
      ),
      body: ListOfNotes(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          NoteDialog.open(context);
        },
      ),
    );
  }
}
