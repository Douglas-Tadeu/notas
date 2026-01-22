import 'package:flutter/material.dart';
import '../pages/add_note_page.dart';
import 'note.dart';

class NoteDialog {
  static Future<Note?> open(BuildContext context, {Note? note}) {
    return showDialog<Note>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(note == null ? "Adicionar Nota" : "Editar Nota"),
          scrollable: true,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [AddNotePage(note: note,)],
          ),
          insetPadding: EdgeInsets.all(30),
        );
      },
    );
  }
}
