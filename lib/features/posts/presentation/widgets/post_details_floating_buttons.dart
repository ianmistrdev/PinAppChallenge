import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/features/home/presentation/controller/selected_article_controller.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/posts_list_controller.dart';
import '../../../../constants/sizes.dart';

class PostDetailsFloatingButton extends ConsumerWidget {
  const PostDetailsFloatingButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var selectedPost = ref.watch(selectedPostControllerProvider);

    return FloatingActionButton(
      child: Icon(
        selectedPost!.isFavourite
            ? Icons.favorite_rounded
            : Icons.favorite_border_rounded,
        color: Colors.white,
        size: Sizes.largeIconSize,
      ),
      onPressed: () {
        var index = ref.read(selectedPostIndexControllerProvider);
        ref
            .read(postsListControllerProvider.notifier)
            .markAsFavourite(
              index: index!,
              isFavourite: !selectedPost.isFavourite,
            );
      },
    );
  }
}
