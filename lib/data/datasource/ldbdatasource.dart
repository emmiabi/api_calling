import 'package:hive/hive.dart';

import '../models/post_models.dart';

class LocalDataSource {
  static const String boxName = 'postsBox';

  Future<void> cachePosts(List<PostModel> posts) async {
    final box = Hive.box<PostModel>(boxName);
    await box.clear();
    await box.addAll(posts);
  }

  List<PostModel> getCachedPosts() {
    final box = Hive.box<PostModel>(boxName);
    return box.values.toList();
  }
}
