import '../data/dtos/post_dto.dart';
import 'post.dart';

extension PostToDTOMapper on Post {
  PostDTO toDTO() {
    return PostDTO(
      id: id,
      title: title,
      content: content,
      isFavourite: isFavourite,
      imageURL: imageURL,
      author: author,
    );
  }
}

extension PostDTOToDomainMapper on PostDTO {
  Post toDomain() {
    return Post(
      id: id!,
      author: author!,
      content: content!,
      isFavourite: isFavourite!,
      title: title!,
    );
  }
}
