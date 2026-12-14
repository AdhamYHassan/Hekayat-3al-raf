import 'package:hekayat_3al_raf/core/network/inetwork_helper.dart';
import 'package:hekayat_3al_raf/features/regions/data/datasources/i_regions_remote_data_source.dart';
import 'package:hekayat_3al_raf/features/regions/data/models/region_details_dto.dart';

class RegionsRemoteDataSource implements IRegionsRemoteDataSource {
  final InetworkHelper _networkHelper;

  const RegionsRemoteDataSource(this._networkHelper);

  @override
  Future<RegionDetailsResponseDto> getRegionDetails(String slug) async {
    final response = await _networkHelper.get('regions/$slug/');
    return RegionDetailsResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
