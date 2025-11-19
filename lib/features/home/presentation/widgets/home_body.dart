import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/constants/strings.dart';
import 'package:pinapp_challenge/constants/text_style_theme.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/posts_list_controller.dart';
import 'package:pinapp_challenge/features/home/presentation/widgets/post_card.dart';

class HomeBody extends ConsumerWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var posts = ref.watch(postsListControllerProvider);

    return posts.when(
      data: (data) => data == null
          ? Center(
              child: Text(
                Strings.errorTryAgain,
                style: TextStyleTheme.contentTextStyle,
              ),
            )
          : data.isEmpty
          ? Center(
              child: Text(
                Strings.noPosts,
                style: TextStyleTheme.contentTextStyle,
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: RefreshIndicator(
                color: Colors.white,
                onRefresh: () => ref
                    .read(postsListControllerProvider.notifier)
                    .getPosts(filterText: null),
                child: ListView.separated(
                  itemCount: data.length,
                  itemBuilder: (_, postIndex) {
                    return PostCard(
                      selectedPost: data[postIndex],
                      selectedPostIndex: postIndex,
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 8),
                ),
              ),
            ),
      error: (error, stackTrace) => Center(
        child: Text(
          Strings.errorTryAgain,
          style: TextStyleTheme.contentTextStyle,
        ),
      ),
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}
