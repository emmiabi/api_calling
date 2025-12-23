import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:api_http_dio/main.dart';

import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:api_http_dio/data/datasource/ldbdatasource.dart';
import 'package:api_http_dio/data/datasource/rmdatasource.dart';
import 'package:api_http_dio/data/repositories/post_repository_impl.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    final repository = PostRepositoryImpl(
      RemoteDataSourceImpl(Dio()),
      LocalDataSource(),
      Connectivity(),
    );

    await tester.pumpWidget(
      MyApp(repository: repository),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
