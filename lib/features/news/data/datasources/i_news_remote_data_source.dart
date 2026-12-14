import 'package:hekayat_3al_raf/features/news/data/models/news_details_dto.dart';
import 'package:hekayat_3al_raf/features/news/data/models/paginated_news_dto.dart';

abstract class INewsRemoteDataSource {
  Future<PaginatedNewsResponseDto> getNewsList({
    int limit = 10,
    int offset = 0,
  });

  Future<NewsDetailsResponseDto> getNewsDetails(int id);
}
