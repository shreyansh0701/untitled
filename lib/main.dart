import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';

import 'data/repository/image_repository_impl.dart';
import 'domain/usecases/search_images.dart';
import 'presentation/provider/images_provider.dart';
import 'presentation/screens/api_integration.dart';

void main() {
  final dio = Dio();

  dio.options.headers["Authorization"] =
  "Bearer YOUR_ACCESS_TOKEN";

  final repository = ImageRepositoryImpl(dio);
  final usecase = SearchImages(repository);

  runApp(MyApp(usecase));
}

class MyApp extends StatelessWidget {
  final SearchImages usecase;

  const MyApp(this.usecase, {super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ImagesProvider(usecase),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ApiIntegrationScreen(),
      ),
    );
  }
}
