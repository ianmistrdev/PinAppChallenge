import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/constants/sizes.dart';
import 'package:pinapp_challenge/features/home/presentation/widgets/refresh_posts_icon_button.dart';
import 'package:pinapp_challenge/features/posts/presentation/controller.dart/posts_list_controller.dart';
import '../../../../constants/text_style_theme.dart';
import '../../../../constants/strings.dart';
import '../controller/app_bar_show_search_bar_controller.dart';
import '../controller/app_bar_size_controller.dart';

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  HomeAppBar({
    required this.appBarSize,
    required this.showSearchWidget,
    super.key,
  });

  @override
  Size get preferredSize => Size.fromHeight(appBarSize);
  final bool showSearchWidget;
  final double appBarSize;
  TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var posts = ref.watch(postsListControllerProvider);

    return AppBar(
      title: Text(
        Strings.appTitle,
        style: TextStyleTheme.titleTextStyle.copyWith(color: Colors.white),
      ),
      centerTitle: true,
      actions: [
        posts.when(
          data: (data) => data == null
              ? RefreshPostsIconButton()
              : IconButton(
                  onPressed: () {
                    ref
                            .read(
                              appBarShowSearchWidgetControllerProvider.notifier,
                            )
                            .state =
                        !showSearchWidget;
                    !showSearchWidget
                        ? ref
                                  .read(appBarSizeControllerProvider.notifier)
                                  .state =
                              100.0
                        : ref
                                  .read(appBarSizeControllerProvider.notifier)
                                  .state =
                              40.0;
                  },
                  icon: Icon(Icons.search_rounded, size: Sizes.iconSize),
                ),
          error: (error, stackTrace) => RefreshPostsIconButton(),
          loading: () => RefreshPostsIconButton(),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(appBarSize),
        child: showSearchWidget
            ? Padding(
                padding: const EdgeInsets.only(
                  right: 8.0,
                  left: 8.0,
                  bottom: 8.0,
                ),
                child: TextField(
                  controller: textController,
                  style: TextStyleTheme.contentTextStyle,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: Strings.search,
                    hintStyle: TextStyleTheme.contentTextStyle,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  keyboardType: TextInputType.webSearch,
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () => ref
                      .read(postsListControllerProvider.notifier)
                      .getPosts(
                        filterText: textController.text.isEmpty
                            ? null
                            : textController.text,
                      ),
                ),
              )
            : SizedBox.shrink(),
      ),
      toolbarHeight: appBarSize,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
    );
  }
}
