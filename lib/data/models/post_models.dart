import 'package:hive/hive.dart';
import '../../domain/entities/post.dart';

part 'post_models.g.dart';

@HiveType(typeId: 0)
class PostModel extends HiveObject implements Post {
  @HiveField(0)
  @override
  final int id;

  @HiveField(1)
  @override
  final String title;

  @HiveField(2)
  @override
  final String body;

  PostModel({
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
