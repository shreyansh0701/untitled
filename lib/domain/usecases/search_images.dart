import '../repository/image_repository.dart';
import '../../data/models/shutterstock_response.dart';

class SearchImages {
  final ImageRepository repository;

  SearchImages(this.repository);

  Future<List<Datum>> call(String query) {
    return repository.searchImages(query);
  }
}
