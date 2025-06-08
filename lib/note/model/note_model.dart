class NoteModel {
  final int? id;
  final String content;

  NoteModel({this.id, required this.content});

  Map<String , dynamic> toMap() {
    return {
      'content' : content
    };
  }
  factory NoteModel.fromMap(Map<String,dynamic> json) {
    return NoteModel (
    id: json['id'],
    content: json['content'],
    );
  }
}