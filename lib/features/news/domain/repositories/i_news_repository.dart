import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/news/domain/entities/paginated_news_entity.dart';

abstract class INewsRepository {
  Future<ApiResult<PaginatedNewsEntity>> getNewsList({
    int limit = 10,
    int offset = 0,
  });

  Future<ApiResult<NewsFeedItemEntity>> getNewsDetails(int id);
}
