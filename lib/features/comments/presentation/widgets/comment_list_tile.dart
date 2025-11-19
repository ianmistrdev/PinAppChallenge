import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/constants/strings.dart';
import 'package:pinapp_challenge/constants/text_style_theme.dart';
import '../../domain/comment.dart';

class CommentListTile extends ConsumerWidget {
  const CommentListTile({super.key, required this.selectedComment});

  final Comment selectedComment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      isThreeLine: true,
      leading: CircleAvatar(backgroundImage: AssetImage(Strings.noImage)),
      title: Text(
        selectedComment.author,
        style: TextStyleTheme.commentTitleTextStyle,
      ),
      subtitle: Text(
        selectedComment.content,
        style: TextStyleTheme.commentContentTextStyle,
      ),
    );
  }
}
