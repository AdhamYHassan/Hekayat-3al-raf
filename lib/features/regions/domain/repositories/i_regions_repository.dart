import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';

abstract class IRegionsRepository {
  Future<ApiResult<RegionDetailsEntity>> getRegionDetails(String slug);
}
