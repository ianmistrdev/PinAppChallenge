class Comment {
  Comment({
    required this.id,
    required this.author,
    required this.content,
    required this.postID,
    required this.title,
  });

  final int id;
  final int postID;
  final String author;
  final String content;
  final String title;

  Comment copyWith({
    int? id,
    String? author,
    String? content,
    String? title,
    int? postID,
  }) {
    return Comment(
      id: id ?? this.id,
      author: author ?? this.author,
      content: content ?? this.content,
      postID: postID ?? this.postID,
      title: title ?? this.title,
    );
  }
}
