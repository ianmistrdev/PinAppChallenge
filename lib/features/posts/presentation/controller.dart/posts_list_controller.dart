import 'package:pinapp_challenge/features/home/presentation/controller/selected_article_controller.dart';
import 'package:pinapp_challenge/features/posts/domain/post.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'providers.dart';

part 'posts_list_controller.g.dart';

@Riverpod(keepAlive: true)
class PostsListController extends _$PostsListController {
  @override
  Future<List<Post>?> build() async {
    return getPosts(filterText: null);
  }

  Future<List<Post>?> _filterPosts({required String selectedText}) async {
    List<Post>? filteredPosts = List<Post>.empty(growable: true);
    List<Post>? allPosts = state.value;
    try {
      state = AsyncValue.loading();
      if (selectedText.isEmpty) {
        state = AsyncValue.data(allPosts);
        return allPosts;
      }
      filteredPosts = allPosts!
          .where(
            (post) =>
                post.title.contains(selectedText) ||
                post.content.contains(selectedText),
          )
          .toList();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }

    state = AsyncValue.data(filteredPosts);
    return filteredPosts;
  }

  Future<List<Post>?> getPosts({required String? filterText}) async {
    state = AsyncValue.loading();
    List<Post>? response = List<Post>.empty(growable: true);

    try {
      var postRepository = ref.read(postsRepositoryProvider);
      response = await postRepository.getPosts();

      if (filterText != null) {
        response = await _filterPosts(selectedText: filterText);
      }
      state = AsyncValue.data(response);
      return response;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
    return null;
  }

  void markAsFavourite({required int index, required bool isFavourite}) {
    var currentState = state;

    var selectedPost = currentState.value![index];

    selectedPost = selectedPost.copyWith(isFavourite: isFavourite);

    currentState.value!.removeAt(index);
    currentState.value!.insert(index, selectedPost);

    ref.read(selectedPostControllerProvider.notifier).state = selectedPost;
    state = AsyncValue.data(currentState.value);
  }
}
