import 'package:pinapp_challenge/features/posts/data/repositories/i_posts_repository.dart';
import 'package:pinapp_challenge/features/posts/domain/post_mapper.dart';

import '../../domain/post.dart';
import '../data_sources/i_posts_data_source.dart';

class PostsRepository implements IPostsRepository {
  PostsRepository({required postsDataSource})
    : _postsDataSource = postsDataSource;

  final IPostsDataSource _postsDataSource;

  @override
  Future<List<Post>> getPosts() async {
    var postResponse = await _postsDataSource.getPosts();

    return postResponse.map((post) => post.toDomain()).toList();
  }
}
