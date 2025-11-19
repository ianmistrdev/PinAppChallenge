import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinapp_challenge/config/responsive.dart';
import 'package:pinapp_challenge/constants/sizes.dart';
import 'package:pinapp_challenge/constants/text_style_theme.dart';
import 'package:pinapp_challenge/constants/strings.dart';

import '../../../comments/presentation/controllers/comments_list_controller.dart';
import '../../../posts/domain/post.dart';
import '../controller/selected_article_controller.dart';

class PostCard extends ConsumerWidget {
  const PostCard({
    super.key,
    required this.selectedPost,
    required this.selectedPostIndex,
  });

  final Post selectedPost;
  final int selectedPostIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var responsive = Responsive(context);

    return GestureDetector(
      onTap: () {
        ref.read(selectedPostControllerProvider.notifier).state = selectedPost;
        ref.read(selectedPostIndexControllerProvider.notifier).state =
            selectedPostIndex;
        ref.read(commentsListControllerProvider.notifier).getComments();
        context.go(Strings.postDetailsScreen);
      },
      child: SizedBox(
        height: responsive.hp(44.0),
        width: double.infinity,
        child: Card.filled(
          color: Colors.white,
          elevation: 2,
          child: Column(
            children: [
              SizedBox(
                height: responsive.hp(30),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.only(
                    topRight: Radius.circular(16.0),
                    topLeft: Radius.circular(16.0),
                  ),
                  child: Image.network(
                    selectedPost.imageURL,
                    errorBuilder: (context, error, stackTrace) =>
                        Image.asset(Strings.noImage),
                    fit: BoxFit.fitHeight,
                    width: double.infinity,
                    height: responsive.hp(20),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    SizedBox(
                      width: responsive.wp(50),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedPost.title,
                            style: TextStyleTheme.postTitleTextStyle,
                            overflow: TextOverflow.fade,
                            maxLines: 2,
                          ),
                          Text(
                            selectedPost.author,
                            style: TextStyleTheme.postAuthorTextStyle,
                            overflow: TextOverflow.fade,
                          ),
                        ],
                      ),
                    ),
                    selectedPost.isFavourite
                        ? Container(
                            alignment: Alignment.center,

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              spacing: 4.0,
                              children: [
                                Icon(
                                  Icons.favorite_rounded,
                                  size: Sizes.iconSize,
                                ),
                                SizedBox(
                                  width: responsive.wp(20),
                                  child: Text(
                                    Strings.isFavourite,
                                    style: TextStyleTheme.contentTextStyle,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
