import 'package:dio/dio.dart';

import '../models/post_models.dart';

abstract class RemoteDataSource {
  Future<List<PostModel>> fetchPosts();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final Dio dio;

  RemoteDataSourceImpl(this.dio);

  @override
  Future<List<PostModel>> fetchPosts() async {
    final response =
    await dio.get('https://jsonplaceholder.typicode.com/posts');

    return (response.data as List)
        .map((e) => PostModel.fromJson(e))
        .toList();
  }
}
