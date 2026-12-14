import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/regions/domain/usecases/get_region_details_usecase.dart';
import 'package:hekayat_3al_raf/features/regions/presentation/bloc/region_details_state.dart';

class RegionDetailsCubit extends Cubit<RegionDetailsState> {
  final GetRegionDetailsUseCase _getRegionDetailsUseCase;

  RegionDetailsCubit(this._getRegionDetailsUseCase)
      : super(const RegionDetailsState());

  Future<void> loadRegionDetails(String slug) async {
    emit(
      state.copyWith(
        status: RegionDetailsStatus.loading,
        errorMessage: null,
      ),
    );

    final result = await _getRegionDetailsUseCase(slug);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          state.copyWith(
            status: RegionDetailsStatus.success,
            region: data,
          ),
        );
      case ApiFailure(:final failure):
        emit(
          state.copyWith(
            status: RegionDetailsStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }
}
