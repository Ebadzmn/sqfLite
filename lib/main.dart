

import 'package:flutter/material.dart';
import 'package:sqlite/basixSqLite.dart';
import 'package:sqlite/note/ui/note.dart';

void main () {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Note(),
    );
  }
}
