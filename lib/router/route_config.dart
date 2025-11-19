import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinapp_challenge/constants/strings.dart';
import 'package:pinapp_challenge/features/posts/presentation/post_details_screen.dart';

import '../features/home/presentation/home_screen.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: Strings.postDetailsScreen,
          builder: (BuildContext context, GoRouterState state) {
            return const PostDetailsScreen();
          },
        ),
      ],
    ),
  ],
);
