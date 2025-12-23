import 'package:api_http_dio/data/repositories/post_repository.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../domain/entities/post.dart';

import '../datasource/ldbdatasource.dart';
import '../datasource/rmdatasource.dart';


class PostRepositoryImpl implements PostRepository {
  final RemoteDataSource remote;
  final LocalDataSource local;
  final Connectivity connectivity;

  PostRepositoryImpl(this.remote, this.local, this.connectivity);

  @override
  Future<List<Post>> getPosts() async {
    final network = await connectivity.checkConnectivity();

    if (network != ConnectivityResult.none) {
      final posts = await remote.fetchPosts();
      await local.cachePosts(posts);
      return posts.map<Post>((e) => e).toList();
      //return posts; // PostModel → Post (OK)
    } else {
      final cached = local.getCachedPosts();

      if (cached.isNotEmpty) {
        return cached.map<Post>((e) => e).toList();
        //return cached.cast<Post>();
      } else {
        throw Exception("No Internet & No Cached Data");
      }
    }
  }

}
