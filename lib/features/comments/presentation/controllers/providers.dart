import 'package:pinapp_challenge/config/api_client/api_client.dart';
import 'package:pinapp_challenge/features/comments/data/data_sources/comments_data_source.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/data_sources/i_comments_data_source.dart';
import '../../data/repositories/comments_repository.dart';
import '../../data/repositories/i_comments_repository.dart';

part 'providers.g.dart';

@riverpod
ICommentsDataSource commentsDataSource(Ref ref) {
  return CommentsDataSource(apiClient: ApiClient.instance);
}

@riverpod
ICommentsRepository commentsRepository(Ref ref) {
  return CommentsRepository(
    commentsDataSource: ref.read(commentsDataSourceProvider),
  );
}
