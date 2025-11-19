import 'package:flutter_riverpod/legacy.dart';
import 'package:pinapp_challenge/features/posts/domain/post.dart';

final selectedPostControllerProvider = StateProvider<Post?>((ref) => null);

final selectedPostIndexControllerProvider = StateProvider<int?>((ref) => null);
