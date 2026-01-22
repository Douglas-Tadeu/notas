import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/database_helper.dart';
import 'home_page.dart';
import 'package:intl/intl.dart';

class AddNotePage extends StatefulWidget {
  final Note? note;
  const AddNotePage({super.key, this.note});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      descriptionController.text = widget.note!.description;
      dateController.text = widget.note!.date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
          decoration: InputDecoration(hintText: "Título..."),
        ),
        SizedBox(height: 20),
        TextFormField(
          controller: descriptionController,
          maxLines: 4,
          decoration: InputDecoration(hintText: "Descrição..."),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () async {
                String formattedDate = DateFormat(
                  'dd/MM/yyyy',
                ).format(DateTime.now());

                widget.note?.id != null
                    ? await DatabaseHelper.instance.update(
                        Note(
                          id: widget.note!.id,
                          title: titleController.text,
                          description: descriptionController.text,
                          date: widget.note!.date,
                        ),
                      )
                    : await DatabaseHelper.instance.add(
                        Note(
                          title: titleController.text,
                          description: descriptionController.text,
                          date: formattedDate,
                        ),
                      );

                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (_) => HomePage()));
              },
              child: Text(widget.note == null ? "Adicionar" : "Salvar"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancelar"),
            ),
          ],
        ),
      ],
    );
  }
}
