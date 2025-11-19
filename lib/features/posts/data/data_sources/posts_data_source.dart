import 'package:flutter/material.dart';
import 'package:pinapp_challenge/config/api_client/uris.dart';
import 'package:pinapp_challenge/config/env/env_config.dart';
import 'package:pinapp_challenge/features/posts/data/data_sources/i_posts_data_source.dart';

import '../../../../config/api_client/api_client.dart';
import '../dtos/post_dto.dart';

class PostsDataSource implements IPostsDataSource {
  PostsDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<PostDTO>> getPosts() async {
    late List postDTOResponse;
    try {
      postDTOResponse = await _apiClient.get(
        url: '${EnvConfig.baseURL}${Uris.getPosts}',
      );
    } catch (error) {
      debugPrint(error.toString());
      rethrow;
    }

    return postDTOResponse.map((post) => PostDTO.fromJson(post)).toList();
  }
}
