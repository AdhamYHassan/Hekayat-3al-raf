import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hekayat_3al_raf/core/network/network_result.dart';
import 'package:hekayat_3al_raf/features/news/domain/usecases/get_news_list_usecase.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_list_state.dart';

class NewsListCubit extends Cubit<NewsListState> {
  final GetNewsListUseCase _getNewsListUseCase;
  static const int _pageSize = 10;

  NewsListCubit(this._getNewsListUseCase) : super(const NewsListState());

  Future<void> loadNews({bool isRefresh = false}) async {
    if (!isRefresh && state.status == NewsListStatus.loading) return;

    emit(
      state.copyWith(
        status: NewsListStatus.loading,
        errorMessage: null,
      ),
    );

    final result = await _getNewsListUseCase(limit: _pageSize, offset: 0);
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          state.copyWith(
            status: NewsListStatus.success,
            news: data.news,
            hasMore: data.hasMore,
            isLoadingMore: false,
          ),
        );
      case ApiFailure(:final failure):
        emit(
          state.copyWith(
            status: NewsListStatus.failure,
            errorMessage: failure.message,
            isLoadingMore: false,
          ),
        );
    }
  }

  Future<void> loadMoreNews() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final result = await _getNewsListUseCase(
      limit: _pageSize,
      offset: state.news.length,
    );
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          state.copyWith(
            news: [...state.news, ...data.news],
            hasMore: data.hasMore,
            isLoadingMore: false,
          ),
        );
      case ApiFailure():
        emit(state.copyWith(isLoadingMore: false));
    }
  }
}
