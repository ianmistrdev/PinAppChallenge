import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/features/home/presentation/controller/app_bar_size_controller.dart';

import 'controller/app_bar_show_search_bar_controller.dart';
import 'widgets/widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final showSearchWidget = ref.watch(
      appBarShowSearchWidgetControllerProvider,
    );
    final appBarSize = ref.watch(appBarSizeControllerProvider);

    return Scaffold(
      appBar: HomeAppBar(
        showSearchWidget: showSearchWidget,
        appBarSize: appBarSize,
      ),
      body: HomeBody(),
      backgroundColor: Colors.white,
    );
  }
}
