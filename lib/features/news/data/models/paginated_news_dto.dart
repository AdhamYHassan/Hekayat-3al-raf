import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/data/models/home_api_response_dto.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/news/domain/entities/paginated_news_entity.dart';

class PaginatedNewsResponseDto extends Equatable {
  final bool status;
  final int statusCode;
  final String message;
  final PaginatedNewsDataDto data;

  const PaginatedNewsResponseDto({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory PaginatedNewsResponseDto.fromJson(Map<String, dynamic> json) {
    return PaginatedNewsResponseDto(
      status: json['status'] as bool? ?? false,
      statusCode: json['status_code'] as int? ?? 200,
      message: json['message'] as String? ?? '',
      data: PaginatedNewsDataDto.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  List<Object?> get props => [status, statusCode, message, data];
}

class PaginatedNewsDataDto extends Equatable {
  final int count;
  final String? next;
  final String? previous;
  final List<NewsDto> results;

  const PaginatedNewsDataDto({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory PaginatedNewsDataDto.fromJson(Map<String, dynamic> json) {
    return PaginatedNewsDataDto(
      count: json['count'] as int? ?? 0,
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => NewsDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  PaginatedNewsEntity toDomain() {
    return PaginatedNewsEntity(
      count: count,
      hasMore: next != null && next!.isNotEmpty,
      news: results
          .map(
            (n) => NewsFeedItemEntity(
              id: n.id,
              title: n.title,
              description: n.description,
              imageUrl: n.image,
              videoUrl: n.video,
              created: n.created,
            ),
          )
          .toList(),
    );
  }

  @override
  List<Object?> get props => [count, next, previous, results];
}
