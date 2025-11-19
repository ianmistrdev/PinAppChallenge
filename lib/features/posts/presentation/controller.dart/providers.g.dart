// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(postsDataSource)
const postsDataSourceProvider = PostsDataSourceProvider._();

final class PostsDataSourceProvider
    extends
        $FunctionalProvider<PostsDataSource, PostsDataSource, PostsDataSource>
    with $Provider<PostsDataSource> {
  const PostsDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postsDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postsDataSourceHash();

  @$internal
  @override
  $ProviderElement<PostsDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PostsDataSource create(Ref ref) {
    return postsDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostsDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostsDataSource>(value),
    );
  }
}

String _$postsDataSourceHash() => r'46f996ad3e550065969d30c381641e40cd61d91c';

@ProviderFor(postsRepository)
const postsRepositoryProvider = PostsRepositoryProvider._();

final class PostsRepositoryProvider
    extends
        $FunctionalProvider<PostsRepository, PostsRepository, PostsRepository>
    with $Provider<PostsRepository> {
  const PostsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postsRepositoryHash();

  @$internal
  @override
  $ProviderElement<PostsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PostsRepository create(Ref ref) {
    return postsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostsRepository>(value),
    );
  }
}

String _$postsRepositoryHash() => r'458f53ccce8859f6fb1ce0cc44efa9ea7e902c40';
