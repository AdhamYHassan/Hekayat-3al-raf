import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/data/models/home_api_response_dto.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';

class NewsDetailsResponseDto extends Equatable {
  final bool status;
  final int statusCode;
  final String message;
  final NewsDto data;

  const NewsDetailsResponseDto({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory NewsDetailsResponseDto.fromJson(Map<String, dynamic> json) {
    return NewsDetailsResponseDto(
      status: json['status'] as bool? ?? false,
      statusCode: json['status_code'] as int? ?? 200,
      message: json['message'] as String? ?? '',
      data: NewsDto.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  NewsFeedItemEntity toDomain() {
    return NewsFeedItemEntity(
      id: data.id,
      title: data.title,
      description: data.description,
      imageUrl: data.image,
      videoUrl: data.video,
      created: data.created,
    );
  }

  @override
  List<Object?> get props => [status, statusCode, message, data];
}
