import 'package:dio/dio.dart';
import '../models/shutterstock_response.dart';
import '../../domain/repository/image_repository.dart';

class ImageRepositoryImpl implements ImageRepository {
  final Dio dio;

  ImageRepositoryImpl(this.dio);

  @override
  Future<List<Datum>> searchImages(String query) async {
    final response = await dio.get(
      "https://api.shutterstock.com/v2/images/search",
      queryParameters: {
        "query": query,
        "per_page": 20,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer v2/bUtUYzU1Q3pnS29yTDVraVFQRlZVRFoxTUJva1RwUUwvNDgwNTM1MDQzL2N1c3RvbWVyLzQvTGxSVDdleXlQMm9HNDRJNUNFczNxRnlpU3lHNmtpVFFCSWhGSjJyb1Y3N01fNGlXRkNLOUVjV081Z2FCU3U1OGx5dmVjaEJ2dGFCbm42N0dDdEF0S2tHM3BYc3lybWpiWWVoay1DT2JSV290UmEzdEFsRUhuVHdJcmd2R3F6SjVxM2lLTjd2Szc3c1ZHMjZDQ1ViT0RmUEZnQ3MyMzBhVmhxV2JMLWszV2U3V3FidmdZVTA3SENVbFh2TE51bTQwNXl3cjFZdzJqX2hpS0ZIMDlLUWRBdy9rZ3RMUU1VN3NJZTFlcG5BUk5WenBR",
        },
      ),
    );

    final data = Welcome.fromJson(response.data);
    return data.data ?? [];
  }
}
