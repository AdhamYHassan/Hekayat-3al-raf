import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/news/domain/repositories/i_news_repository.dart';

class GetNewsDetailsUseCase {
  final INewsRepository _repository;

  const GetNewsDetailsUseCase(this._repository);

  Future<ApiResult<NewsFeedItemEntity>> call(int id) {
    return _repository.getNewsDetails(id);
  }
}
