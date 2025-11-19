import 'package:flutter/material.dart';
import 'package:pinapp_challenge/config/api_client/uris.dart';
import 'package:pinapp_challenge/config/env/env_config.dart';
import '../../../../config/api_client/api_client.dart';
import '../dtos/comment_dto.dart';
import 'i_comments_data_source.dart';

class CommentsDataSource implements ICommentsDataSource {
  CommentsDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<CommentDTO>> getComments({required int postID}) async {
    late List commentDTOResponse;
    try {
      String url =
          '${EnvConfig.baseURL}${Uris.getComments.replaceAll('id', postID.toString())}';
      commentDTOResponse = await _apiClient.get(url: url);
    } catch (error) {
      debugPrint(error.toString());
      rethrow;
    }

    return commentDTOResponse
        .map((comment) => CommentDTO.fromJson(comment))
        .toList();
  }
}
