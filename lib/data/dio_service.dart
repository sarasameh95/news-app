
import 'package:dio/dio.dart';
import 'package:news_app/data/network_constants.dart';
import 'package:news_app/data/models/news_model.dart';

class DioService {
  final dio = Dio();

  Future<List<NewsModel>> getNews({required String searchedItem}) async {
    final response = await dio.get(
      
      '$baseUrl$newsEndpoint?q=$searchedItem&apiKey=f63e70879084410e94472983ccee8294',
    );
    return (response.data['articles'] as List)
        .map((article) => NewsModel.fromJson(article))
        .toList();
  }
}
