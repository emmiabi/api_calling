import 'package:api_http_dio/presentation/bloc/post_event.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'data/datasource/ldbdatasource.dart';
import 'data/datasource/rmdatasource.dart';
import 'data/models/post_models.dart';
import 'data/repositories/post_repository_impl.dart';
import 'domain/usecases/get_posts_usecas.dart';
import 'presentation/bloc/post_bloc.dart';
import 'presentation/pages/post_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hive init
  await Hive.initFlutter();
  Hive.registerAdapter(PostModelAdapter());
  await Hive.openBox<PostModel>('postsBox');

  final PostRepositoryImpl repository = PostRepositoryImpl(
    RemoteDataSourceImpl(Dio()),
    LocalDataSource(),
    Connectivity(),
  );

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final PostRepositoryImpl repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => PostBloc(GetPostsUseCase(repository))
          ..add(FetchPosts()), // API call ONCE
        child: PostPage(),
      ),
    );
  }
}
