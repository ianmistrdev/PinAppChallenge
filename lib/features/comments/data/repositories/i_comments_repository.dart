import '../../domain/comment.dart';

abstract class ICommentsRepository {
  Future<List<Comment>> getComments({required int postID});
}
