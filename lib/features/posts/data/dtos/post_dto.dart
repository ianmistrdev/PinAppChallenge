import '../../../../constants/strings.dart';

class PostDTO {
  PostDTO({
    required this.id,
    required this.title,
    required this.content,
    required this.isFavourite,
    required this.imageURL,
    required this.author,
  });

  factory PostDTO.fromJson(Map<String, dynamic> json) {
    return PostDTO(
      id: json['id'],
      title: json['title'],
      content: json['body'],
      isFavourite: false,
      imageURL: Strings.noImage,
      author: json['author'] ?? Strings.noAuthor,
    );
  }

  int? id;
  String? author;
  String? content;
  String? imageURL;
  bool? isFavourite;
  String? title;
}
