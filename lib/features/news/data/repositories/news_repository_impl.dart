import 'package:hekayat_3al_raf/core/network/failure.dart';
import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/news/data/datasources/i_news_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/news/domain/entities/paginated_news_entity.dart';
import 'package:hekayat_3al_raf/features/news/domain/repositories/i_news_repository.dart';

class NewsRepositoryImpl implements INewsRepository {
  final INewsRemoteDataSource _remoteDataSource;

  const NewsRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<PaginatedNewsEntity>> getNewsList({
    int limit = 10,
    int offset = 0,
  }) async {
    try {
      final response = await _remoteDataSource.getNewsList(
        limit: limit,
        offset: offset,
      );
      if (response.status) {
        return ApiSuccess(response.data.toDomain());
      }
      return ApiFailure(
        ServerFailure(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to load news',
        ),
      );
    } catch (e) {
      return ApiFailure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<ApiResult<NewsFeedItemEntity>> getNewsDetails(int id) async {
    try {
      final response = await _remoteDataSource.getNewsDetails(id);
      if (response.status) {
        return ApiSuccess(response.toDomain());
      }
      return ApiFailure(
        ServerFailure(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to load news details',
        ),
      );
    } catch (e) {
      return ApiFailure(ServerFailure(e.toString()));
    }
  }
}
