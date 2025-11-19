import 'package:pinapp_challenge/config/api_client/api_client.dart';
import 'package:pinapp_challenge/features/posts/data/data_sources/posts_data_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/posts_repository.dart';

part 'providers.g.dart';

@riverpod
PostsDataSource postsDataSource(Ref ref) {
  return PostsDataSource(apiClient: ApiClient.instance);
}

@riverpod
PostsRepository postsRepository(Ref ref) {
  return PostsRepository(postsDataSource: ref.read(postsDataSourceProvider));
}
