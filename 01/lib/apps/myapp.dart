import 'package:flutter/material.dart';
import 'package:nguyen_minh_vuong_storage/screens/note_list_screen.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter SQLite CRUD',
      debugShowCheckedModeBanner: false,
      home: NoteListScreen(),
    );
  }
}