import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';

class RegionDetailsResponseDto extends Equatable {
  final bool status;
  final int statusCode;
  final String message;
  final RegionDetailsDto data;

  const RegionDetailsResponseDto({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory RegionDetailsResponseDto.fromJson(Map<String, dynamic> json) {
    return RegionDetailsResponseDto(
      status: json['status'] as bool? ?? false,
      statusCode: json['status_code'] as int? ?? 200,
      message: json['message'] as String? ?? '',
      data: RegionDetailsDto.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  List<Object?> get props => [status, statusCode, message, data];
}

class RegionDetailsDto extends Equatable {
  final String slug;
  final String title;
  final String places;
  final String description;
  final String image;
  final String videoUrl;
  final String? embedSrc;
  final bool isPortrait;
  final bool isIllustrative;

  const RegionDetailsDto({
    required this.slug,
    required this.title,
    required this.places,
    required this.description,
    required this.image,
    this.videoUrl = '',
    this.embedSrc,
    this.isPortrait = false,
    this.isIllustrative = true,
  });

  factory RegionDetailsDto.fromJson(Map<String, dynamic> json) {
    final videoEmbed = json['video_embed'] as Map<String, dynamic>?;
    return RegionDetailsDto(
      slug: json['slug'] as String? ?? '',
      title: json['title'] as String? ?? '',
      places: json['places'] as String? ?? '',
      description: json['description'] as String? ?? '',
      image: json['image'] as String? ?? '',
      videoUrl: json['video_url'] as String? ?? '',
      embedSrc: videoEmbed?['src'] as String?,
      isPortrait: videoEmbed?['portrait'] as bool? ?? false,
      isIllustrative: json['is_illustrative'] as bool? ?? true,
    );
  }

  RegionDetailsEntity toDomain() {
    return RegionDetailsEntity(
      slug: slug,
      title: title,
      places: places,
      description: description,
      imageUrl: image,
      videoUrl: videoUrl,
      embedSrc: embedSrc,
      isPortrait: isPortrait,
      isIllustrative: isIllustrative,
    );
  }

  @override
  List<Object?> get props => [
        slug,
        title,
        places,
        description,
        image,
        videoUrl,
        embedSrc,
        isPortrait,
        isIllustrative,
      ];
}
