import '../../../constants/strings.dart';

class Post {
  Post({
    required this.id,
    required this.author,
    required this.content,
    required this.isFavourite,
    required this.title,
    this.imageURL = Strings.defaultImage,
  });

  final int id;
  final String author;
  final String content;
  final String imageURL;
  final bool isFavourite;
  final String title;

  Post copyWith({
    int? id,
    String? author,
    String? content,
    String? imageURL,
    bool? isFavourite,
    String? title,
  }) {
    return Post(
      id: id ?? this.id,
      author: author ?? this.author,
      content: content ?? this.content,
      isFavourite: isFavourite ?? this.isFavourite,
      title: title ?? this.title,
    );
  }
}
