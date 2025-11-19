import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/features/comments/presentation/controllers/comments_list_controller.dart';
import '../../../../constants/strings.dart';
import '../../../../constants/text_style_theme.dart';
import 'widgets.dart';

class CommentsList extends ConsumerWidget {
  const CommentsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var comments = ref.watch(commentsListControllerProvider);

    return comments.when(
      data: (data) => data == null || data.isEmpty
          ? SliverToBoxAdapter(
              child: Center(
                child: Text(
                  Strings.noComments,
                  style: TextStyleTheme.contentTextStyle,
                ),
              ),
            )
          : SliverList(
              delegate: SliverChildBuilderDelegate(
                childCount: data.length,
                (_, commentIndex) =>
                    CommentListTile(selectedComment: data[commentIndex]),
              ),
            ),
      error: (error, stackTrace) => SliverToBoxAdapter(
        child: Center(
          child: Text(
            Strings.noComments,
            style: TextStyleTheme.contentTextStyle,
          ),
        ),
      ),
      loading: () =>
          SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
    );
  }
}
