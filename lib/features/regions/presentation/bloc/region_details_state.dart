import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';

enum RegionDetailsStatus { initial, loading, success, failure }

class RegionDetailsState extends Equatable {
  final RegionDetailsStatus status;
  final RegionDetailsEntity? region;
  final String? errorMessage;

  const RegionDetailsState({
    this.status = RegionDetailsStatus.initial,
    this.region,
    this.errorMessage,
  });

  RegionDetailsState copyWith({
    RegionDetailsStatus? status,
    RegionDetailsEntity? region,
    String? errorMessage,
  }) {
    return RegionDetailsState(
      status: status ?? this.status,
      region: region ?? this.region,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, region, errorMessage];
}
