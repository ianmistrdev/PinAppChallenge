// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comments_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CommentsListController)
const commentsListControllerProvider = CommentsListControllerProvider._();

final class CommentsListControllerProvider
    extends $AsyncNotifierProvider<CommentsListController, List<Comment>?> {
  const CommentsListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commentsListControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commentsListControllerHash();

  @$internal
  @override
  CommentsListController create() => CommentsListController();
}

String _$commentsListControllerHash() =>
    r'25285e15fb0c225b6046c97df78b0656776ed63b';

abstract class _$CommentsListController extends $AsyncNotifier<List<Comment>?> {
  FutureOr<List<Comment>?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Comment>?>, List<Comment>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Comment>?>, List<Comment>?>,
              AsyncValue<List<Comment>?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
