import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/config/responsive.dart';
import 'package:pinapp_challenge/constants/text_style_theme.dart';

import '../../../comments/presentation/widgets/widgets.dart';
import '../../../home/presentation/controller/selected_article_controller.dart';

class PostDetailsBody extends ConsumerWidget {
  const PostDetailsBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final responsive = Responsive(context);
    final selectedPost = ref.watch(selectedPostControllerProvider);
    final contentPadding = responsive.wp(8.0);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: responsive.hp(28.0),
          pinned: true,
          floating: false,
          snap: false,
          flexibleSpace: FlexibleSpaceBar(
            expandedTitleScale: 1.4,
            titlePadding: EdgeInsets.only(
              left: responsive.wp(12.0),
              right: responsive.wp(4.0),
              bottom: responsive.hp(2.0),
            ),
            title: Text(
              selectedPost!.title,
              textAlign: TextAlign.start,
              style: TextStyleTheme.postTitleTextStyle.copyWith(
                color: Colors.white,
              ),
            ),
            background: Image.network(selectedPost.imageURL, fit: BoxFit.cover),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(contentPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16.0,
              children: [
                Text(
                  selectedPost.title,
                  style: TextStyleTheme.postTitleTextStyle,
                ),
                Text(
                  selectedPost.content,
                  style: TextStyleTheme.contentTextStyle,
                ),
              ],
            ),
          ),
        ),
        CommentsList(),
        SliverPadding(
          padding: EdgeInsetsGeometry.only(bottom: responsive.hp(16.0)),
        ),
      ],
    );
  }
}
