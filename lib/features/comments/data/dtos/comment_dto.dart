import '../../../../constants/strings.dart';

class CommentDTO {
  CommentDTO({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.postID,
  });

  factory CommentDTO.fromJson(Map<String, dynamic> json) {
    return CommentDTO(
      id: json['id'],
      title: json['name'],
      content: json['body'],
      author: json['email'] ?? Strings.noAuthor,
      postID: json['postId'],
    );
  }

  int? id;
  String? author;
  String? content;
  int? postID;
  String? title;
}
