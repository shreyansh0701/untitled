import 'package:flutter/material.dart';
import '../../domain/usecases/search_images.dart';
import '../../data/models/shutterstock_response.dart';



class ImagesProvider extends ChangeNotifier {
  final SearchImages searchImages;

  ImagesProvider(this.searchImages);

  List<Datum> images = [];
  bool isLoading = false;

  String query = "nature";

  /// available sizes
  List<String> sizes = [
    "preview",
    "preview_600",
    "preview_1000",
    "preview_1500"
  ];

  String selectedSize = "preview";

  Future<void> search(String newQuery) async {
    query = newQuery;

    isLoading = true;
    notifyListeners();

    final result = await searchImages(query);
    images = result;

    isLoading = false;
    notifyListeners();
  }

  void changeSize(String size) {
    selectedSize = size;
    notifyListeners();
  }

  String getImageUrl(Datum image) {
    final assets = image.assets;

    switch (selectedSize) {
      case "preview_600":
        return assets?.preview600?.url ?? "";
      case "preview_1000":
        return assets?.preview1000?.url ?? "";
      case "preview_1500":
        return assets?.preview1500?.url ?? "";
      default:
        return assets?.preview?.url ?? "";
    }
  }
}
