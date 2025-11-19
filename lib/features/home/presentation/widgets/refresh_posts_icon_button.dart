import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/posts_list_controller.dart';
import '../../../../constants/sizes.dart';

class RefreshPostsIconButton extends ConsumerWidget {
  const RefreshPostsIconButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        ref
            .read(postsListControllerProvider.notifier)
            .getPosts(filterText: null);
      },
      icon: Icon(Icons.refresh_rounded, size: Sizes.iconSize),
    );
  }
}
