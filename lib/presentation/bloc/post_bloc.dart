import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_posts_usecas.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final GetPostsUseCase useCase;

  PostBloc(this.useCase) : super(PostLoading()) {
    on<FetchPosts>((event, emit) async {
      emit(PostLoading());
      try {
        final posts = await useCase();
        emit(PostLoaded(posts));
      } catch (e) {
        emit(PostError(e.toString()));
      }
    });
  }
}
