// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PostsListController)
const postsListControllerProvider = PostsListControllerProvider._();

final class PostsListControllerProvider
    extends $AsyncNotifierProvider<PostsListController, List<Post>?> {
  const PostsListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postsListControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postsListControllerHash();

  @$internal
  @override
  PostsListController create() => PostsListController();
}

String _$postsListControllerHash() =>
    r'fedd172666690d4d064fd45678af3a880f169e90';

abstract class _$PostsListController extends $AsyncNotifier<List<Post>?> {
  FutureOr<List<Post>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Post>?>, List<Post>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Post>?>, List<Post>?>,
              AsyncValue<List<Post>?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
