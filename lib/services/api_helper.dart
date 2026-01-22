import 'dart:convert';

import 'package:notas/models/note.dart';
import 'package:http/http.dart' as http;

class ApiHelper {
  Future<List<Note>> fetch(String userUrl) async {
    var url = Uri.parse(userUrl);
    var response = await http.get(url);
    final List<dynamic> jsonList = jsonDecode(response.body);
    return jsonList.map((e) => Note.fromMap(e)).toList();
  }
}
