import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/features/posts/data/repositories/posts_repository.dart';
import 'package:pinapp_challenge/features/posts/domain/post.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/posts_list_controller.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

class MockPostsRepository extends Mock implements PostsRepository {}

void main() {
  test('Get posts test', () async {
    final mockPostsRepository = MockPostsRepository();

    final fakePostsList = [
      Post(
        id: 1,
        author: 'Autor 3',
        content:
            'Lorem Ipsum es simplemente el texto de relleno de las imprentas y archivos de texto.',
        isFavourite: false,
        title: 'Title',
      ),
      Post(
        id: 2,
        author: 'Autor 3',
        content:
            'Lorem Ipsum es simplemente el texto de relleno de las imprentas y archivos de texto.',
        isFavourite: true,
        title: 'Title',
      ),
    ];

    when(
      () => mockPostsRepository.getPosts(),
    ).thenAnswer((_) async => fakePostsList);

    final container = ProviderContainer(
      overrides: [
        postsRepositoryProvider.overrideWithValue(mockPostsRepository),
      ],
    );
    final state = await container
        .read(postsListControllerProvider.notifier)
        .getPosts(filterText: null);

    expect(state, fakePostsList);
  });
}
