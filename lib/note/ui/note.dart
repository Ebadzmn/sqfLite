import 'package:flutter/material.dart';
import 'package:sqlite/note/dbHandler/db_handler.dart';
import 'package:sqlite/note/widget/text_widget.dart';
import '../model/note_model.dart';

class Note extends StatefulWidget {
  const Note({super.key});

  @override
  State<Note> createState() => _NoteState();
}

class _NoteState extends State<Note> {


  final TextEditingController _contentTEController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final DBHelper dbHelper = DBHelper();
  List<NoteModel> _notes = [];



  void _refreshNotes() async {
    final Data = await dbHelper.getNotes();
    setState(() {
      _notes = Data;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _refreshNotes();
  }

  void _addNote() async {
    if (_formKey.currentState!.validate()){
      await dbHelper.insertNote(NoteModel(content: _contentTEController.text.trim()));
      _contentTEController.clear();
      _refreshNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Note'),
      ),

      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextWidget(contentTEController: _contentTEController),
              ElevatedButton(onPressed: _addNote, child: Text('Submit Button')),
              
              Expanded(
                  child: ListView.builder(itemCount:_notes.length,itemBuilder: (context , index) {
                    final note = _notes[index];
                    return ListTile(
                      title: Text(note.content),
                    );
                  })
              )
            ],
          ),
        ),
      ),
    );
  }
}

