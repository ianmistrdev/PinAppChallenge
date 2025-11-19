import '../data/dtos/comment_dto.dart';
import 'comment.dart';

extension CommentToDTOMapper on Comment {
  CommentDTO toDTO() {
    return CommentDTO(
      id: id,
      title: title,
      content: content,
      author: author,
      postID: postID,
    );
  }
}

extension CommentDTOToDomainMapper on CommentDTO {
  Comment toDomain() {
    return Comment(
      id: id!,
      author: author!,
      content: content!,
      postID: postID!,
      title: title!,
    );
  }
}
