
class Note {
  final String title;
  final String content;

  const Note({
    required this.title,
    required this.content,
  });

  Note copyWith({
    String? title,
    String? content,
  }) {
    return Note(
      title: title ?? this.title,
      content: content ?? this.content,
    );
  }

  @override
  String toString() => 'Note(title: $title, content: $content)';
}