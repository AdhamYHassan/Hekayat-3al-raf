import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';

enum NewsListStatus { initial, loading, success, failure }

class NewsListState extends Equatable {
  final NewsListStatus status;
  final List<NewsFeedItemEntity> news;
  final bool hasMore;
  final bool isLoadingMore;
  final String? errorMessage;

  const NewsListState({
    this.status = NewsListStatus.initial,
    this.news = const [],
    this.hasMore = false,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  NewsListState copyWith({
    NewsListStatus? status,
    List<NewsFeedItemEntity>? news,
    bool? hasMore,
    bool? isLoadingMore,
    String? errorMessage,
  }) {
    return NewsListState(
      status: status ?? this.status,
      news: news ?? this.news,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        news,
        hasMore,
        isLoadingMore,
        errorMessage,
      ];
}
