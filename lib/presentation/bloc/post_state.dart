abstract class PostState {}

class PostLoading extends PostState {}
class PostLoaded extends PostState {
  final List posts;
  PostLoaded(this.posts);
}
class PostError extends PostState {
  final String message;
  PostError(this.message);
}
