import 'package:pinapp_challenge/features/comments/domain/comment.dart';
import 'package:pinapp_challenge/features/home/presentation/controller/selected_article_controller.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'providers.dart';

part 'comments_list_controller.g.dart';

@Riverpod(keepAlive: true)
class CommentsListController extends _$CommentsListController {
  @override
  Future<List<Comment>?> build() async {
    return getComments();
  }

  Future<List<Comment>?> getComments() async {
    state = AsyncValue.loading();
    List<Comment>? response = List<Comment>.empty(growable: true);
    var postID = ref.read(selectedPostControllerProvider)!.id;

    try {
      var commentRepository = ref.read(commentsRepositoryProvider);
      response = await commentRepository.getComments(postID: postID);

      state = AsyncValue.data(response);
      return response;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
    return null;
  }
}
