import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/news/domain/usecases/get_news_details_usecase.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_details_state.dart';

class NewsDetailsCubit extends Cubit<NewsDetailsState> {
  final GetNewsDetailsUseCase _getNewsDetailsUseCase;

  NewsDetailsCubit(this._getNewsDetailsUseCase)
      : super(const NewsDetailsState());

  Future<void> loadNewsDetails(int id) async {
    emit(state.copyWith(status: NewsDetailsStatus.loading, errorMessage: null));

    final result = await _getNewsDetailsUseCase(id);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          state.copyWith(
            status: NewsDetailsStatus.success,
            newsItem: data,
          ),
        );
      case ApiFailure(:final failure):
        emit(
          state.copyWith(
            status: NewsDetailsStatus.failure,
            errorMessage: failure.message,
          ),
        );
    }
  }
}
