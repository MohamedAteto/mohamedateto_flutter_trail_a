class NotesModel {
  final int id;
  final String title;
  final String description;
  final String date;

  NotesModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

class NotesList {
  final String? message;
  final List<NotesModel> notes;

  NotesList({required this.message, required this.notes});

  factory NotesList.fromJson(Map<String, dynamic> json) {
    final rawList = json["notes"] as dynamic ?? [];
    final temp = rawList
        .map<NotesModel>(
          (item) => NotesModel(
            id: item["id"] ?? 0,
            title: item["title"] ?? '',
            description: item["description"] ?? '',
            date: item["date"] ?? '',
          ),
        )
        .toList();

    return NotesList(message: json["message"], notes: temp);
  }
}
