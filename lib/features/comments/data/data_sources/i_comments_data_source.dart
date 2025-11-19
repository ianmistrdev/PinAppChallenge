import '../dtos/comment_dto.dart';

abstract class ICommentsDataSource {
  Future<List<CommentDTO>> getComments({required int postID});
}
