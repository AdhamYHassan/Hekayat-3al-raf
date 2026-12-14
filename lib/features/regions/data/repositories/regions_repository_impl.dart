import 'package:hekayat_3al_raf/core/network/failure.dart';
import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/regions/data/datasources/i_regions_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';
import 'package:hekayat_3al_raf/features/regions/domain/repositories/i_regions_repository.dart';

class RegionsRepositoryImpl implements IRegionsRepository {
  final IRegionsRemoteDataSource _remoteDataSource;

  const RegionsRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResult<RegionDetailsEntity>> getRegionDetails(String slug) async {
    try {
      final response = await _remoteDataSource.getRegionDetails(slug);
      if (response.status) {
        return ApiSuccess(response.data.toDomain());
      }
      return ApiFailure(
        ServerFailure(
          response.message.isNotEmpty
              ? response.message
              : 'Failed to load region details',
        ),
      );
    } catch (e) {
      return ApiFailure(ServerFailure(e.toString()));
    }
  }
}
