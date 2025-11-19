// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(commentsDataSource)
const commentsDataSourceProvider = CommentsDataSourceProvider._();

final class CommentsDataSourceProvider
    extends
        $FunctionalProvider<
          ICommentsDataSource,
          ICommentsDataSource,
          ICommentsDataSource
        >
    with $Provider<ICommentsDataSource> {
  const CommentsDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commentsDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commentsDataSourceHash();

  @$internal
  @override
  $ProviderElement<ICommentsDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ICommentsDataSource create(Ref ref) {
    return commentsDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICommentsDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICommentsDataSource>(value),
    );
  }
}

String _$commentsDataSourceHash() =>
    r'ccff9108b5948248057a3777c55a519fb18de167';

@ProviderFor(commentsRepository)
const commentsRepositoryProvider = CommentsRepositoryProvider._();

final class CommentsRepositoryProvider
    extends
        $FunctionalProvider<
          ICommentsRepository,
          ICommentsRepository,
          ICommentsRepository
        >
    with $Provider<ICommentsRepository> {
  const CommentsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commentsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commentsRepositoryHash();

  @$internal
  @override
  $ProviderElement<ICommentsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ICommentsRepository create(Ref ref) {
    return commentsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ICommentsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ICommentsRepository>(value),
    );
  }
}

String _$commentsRepositoryHash() =>
    r'e854c384928e7a3d94be26c440a1c5d479835516';
