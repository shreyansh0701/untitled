import '../../data/models/shutterstock_response.dart';

abstract class ImageRepository {
  Future<List<Datum>> searchImages(String query);
}
