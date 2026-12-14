import 'package:hekayat_3al_raf/core/network/inetwork_helper.dart';
import 'package:hekayat_3al_raf/features/news/data/datasources/i_news_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/news/data/models/news_details_dto.dart';
import 'package:hekayat_3al_raf/features/news/data/models/paginated_news_dto.dart';

class NewsRemoteDataSource implements INewsRemoteDataSource {
  final InetworkHelper _networkHelper;

  const NewsRemoteDataSource(this._networkHelper);

  @override
  Future<PaginatedNewsResponseDto> getNewsList({
    int limit = 10,
    int offset = 0,
  }) async {
    final response = await _networkHelper.get(
      'news/',
      queryParameters: {
        'limit': limit,
        'offset': offset,
      },
    );
    return PaginatedNewsResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NewsDetailsResponseDto> getNewsDetails(int id) async {
    final response = await _networkHelper.get('news/$id/');
    return NewsDetailsResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
