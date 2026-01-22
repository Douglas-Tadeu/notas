import 'package:flutter/material.dart';
import '../models/note.dart';
import '../models/note_dialog.dart';
import '../services/database_helper.dart';

class ListOfNotes extends StatefulWidget {
  const ListOfNotes({super.key});

  @override
  State<ListOfNotes> createState() => _ListOfNotesState();
}

class _ListOfNotesState extends State<ListOfNotes> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Note>>(
      future: DatabaseHelper.instance.getNotes(),
      builder: (BuildContext context, AsyncSnapshot<List<Note>> snapshot) {
        // Checando se a requisição ainda não retornou um valor nulo...
        debugPrint(snapshot.data.toString());
        if (!snapshot.hasData) {
          return Center(
            child: Text(
              "Carregando...",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),
            ),
          );
        }

        final notes = snapshot.data!;
        debugPrint(notes.toString());
        return notes.isEmpty
            ? Center(
                child: Text(
                  "Nenhuma nota cadastrada.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),
                ),
              )
            : ListView.separated(
                itemCount: notes.length,
                itemBuilder: (BuildContext content, int index) {
                  final note = notes[index];
                  return ListTile(
                    title: Text(note.title),
                    subtitle: Text("${note.date} \n${note.description}"),
                    onTap: () {
                      NoteDialog.open(context, note: note);
                    },
                    // leading: Icon(Icons.abc),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        IconButton(
                          onPressed: () {
                            NoteDialog.open(context, note: note);
                          },
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              DatabaseHelper.instance.remove(note.id!);
                            });
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (BuildContext content, int index) {
                  return Divider();
                },
              );
      },
    );
  }
}
