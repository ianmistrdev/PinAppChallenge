import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pinapp_challenge/constants/theme.dart';
import 'package:pinapp_challenge/constants/strings.dart';
import 'package:pinapp_challenge/router/route_config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ProviderScope(
      child: MaterialApp.router(
        routerConfig: router,
        title: Strings.appTitle,
        theme: ThemeDataConfig.themeData,
      ),
    );
  }
}
