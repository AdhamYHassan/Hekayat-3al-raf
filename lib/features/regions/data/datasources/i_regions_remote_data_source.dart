import 'package:hekayat_3al_raf/features/regions/data/models/region_details_dto.dart';

abstract class IRegionsRemoteDataSource {
  Future<RegionDetailsResponseDto> getRegionDetails(String slug);
}
