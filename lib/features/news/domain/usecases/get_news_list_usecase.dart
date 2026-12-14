import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/news/domain/entities/paginated_news_entity.dart';
import 'package:hekayat_3al_raf/features/news/domain/repositories/i_news_repository.dart';

class GetNewsListUseCase {
  final INewsRepository _repository;

  const GetNewsListUseCase(this._repository);

  Future<ApiResult<PaginatedNewsEntity>> call({
    int limit = 10,
    int offset = 0,
  }) {
    return _repository.getNewsList(limit: limit, offset: offset);
  }
}
