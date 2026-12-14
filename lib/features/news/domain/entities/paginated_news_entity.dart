import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';

class PaginatedNewsEntity extends Equatable {
  final int count;
  final bool hasMore;
  final List<NewsFeedItemEntity> news;

  const PaginatedNewsEntity({
    required this.count,
    required this.hasMore,
    required this.news,
  });

  @override
  List<Object?> get props => [count, hasMore, news];
}
