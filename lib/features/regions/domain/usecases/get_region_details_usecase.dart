import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';
import 'package:hekayat_3al_raf/features/regions/domain/repositories/i_regions_repository.dart';

class GetRegionDetailsUseCase {
  final IRegionsRepository _repository;

  const GetRegionDetailsUseCase(this._repository);

  Future<ApiResult<RegionDetailsEntity>> call(String slug) {
    return _repository.getRegionDetails(slug);
  }
}
