import 'package:pinapp_challenge/features/comments/domain/comment_mapper.dart';
import '../../domain/comment.dart';
import '../data_sources/i_comments_data_source.dart';
import 'i_comments_repository.dart';

class CommentsRepository implements ICommentsRepository {
  CommentsRepository({required commentsDataSource})
    : _commentsDataSource = commentsDataSource;

  final ICommentsDataSource _commentsDataSource;

  @override
  Future<List<Comment>> getComments({required int postID}) async {
    var commentResponse = await _commentsDataSource.getComments(postID: postID);

    return commentResponse.map((comment) => comment.toDomain()).toList();
  }
}
