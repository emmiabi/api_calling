import '../../domain/entities/post.dart';


abstract class PostRepository {
  Future<List<Post>> getPosts();
}
