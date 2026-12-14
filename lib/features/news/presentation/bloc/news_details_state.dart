import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';

enum NewsDetailsStatus { initial, loading, success, failure }

class NewsDetailsState extends Equatable {
  final NewsDetailsStatus status;
  final NewsFeedItemEntity? newsItem;
  final String? errorMessage;

  const NewsDetailsState({
    this.status = NewsDetailsStatus.initial,
    this.newsItem,
    this.errorMessage,
  });

  NewsDetailsState copyWith({
    NewsDetailsStatus? status,
    NewsFeedItemEntity? newsItem,
    String? errorMessage,
  }) {
    return NewsDetailsState(
      status: status ?? this.status,
      newsItem: newsItem ?? this.newsItem,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, newsItem, errorMessage];
}
