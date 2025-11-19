import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pinapp_challenge/features/comments/data/repositories/comments_repository.dart';
import 'package:pinapp_challenge/features/comments/domain/comment.dart';
import 'package:pinapp_challenge/features/comments/presentation/controllers/comments_list_controller.dart';
import 'package:pinapp_challenge/features/comments/presentation/controllers/providers.dart';
import 'package:pinapp_challenge/features/home/presentation/controller/selected_article_controller.dart';
import 'package:pinapp_challenge/features/posts/domain/post.dart';
import 'package:riverpod/riverpod.dart';

class MockCommentsRepository extends Mock implements CommentsRepository {}

void main() {
  test('Get comments test', () async {
    final mockCommentsRepo = MockCommentsRepository();

    int postID = 2;
    final fakePost = Post(
      id: postID,
      author: 'Autor 3',
      content:
          'Lorem Ipsum es simplemente el texto de relleno de las imprentas y archivos de texto.',
      isFavourite: false,
      title: 'Title',
    );
    final commentsFakeList = [
      Comment(
        id: 1,
        author: 'Autor 1',
        content:
            'Lorem Ipsum es simplemente el texto de relleno de las imprentas y archivos de texto.',
        postID: postID,
        title: 'Comentario 1',
      ),
      Comment(
        id: 2,
        author: 'Autor 2',
        content:
            'Lorem Ipsum es simplemente el texto de relleno de las imprentas y archivos de texto. ',
        postID: postID,
        title: 'Comentario 2',
      ),
    ];

    when(
      () => mockCommentsRepo.getComments(postID: postID),
    ).thenAnswer((_) async => commentsFakeList);

    final container = ProviderContainer(
      overrides: [
        commentsRepositoryProvider.overrideWithValue(mockCommentsRepo),
      ],
    );
    container.read(selectedPostControllerProvider.notifier).state = fakePost;
    final state = await container
        .read(commentsListControllerProvider.notifier)
        .getComments();

    expect(state, commentsFakeList);
  });
}
