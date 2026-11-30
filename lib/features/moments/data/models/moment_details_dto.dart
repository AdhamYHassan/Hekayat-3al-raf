import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/data/models/home_api_response_dto.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/moments/domain/entities/moment_details_entity.dart';

class MomentDetailsResponseDto extends Equatable {
  final bool status;
  final int statusCode;
  final String message;
  final MomentDetailsDto data;

  const MomentDetailsResponseDto({
    required this.status,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory MomentDetailsResponseDto.fromJson(Map<String, dynamic> json) {
    return MomentDetailsResponseDto(
      status: json['status'] as bool? ?? false,
      statusCode: json['status_code'] as int? ?? 200,
      message: json['message'] as String? ?? '',
      data: MomentDetailsDto.fromJson(
        json['data'] as Map<String, dynamic>? ?? {},
      ),
    );
  }

  @override
  List<Object?> get props => [status, statusCode, message, data];
}

class MomentDetailsDto extends Equatable {
  final int id;
  final String kind;
  final String title;
  final String description;
  final String? image;
  final String? video;
  final String? videoUrl;
  final String? embedSrc;
  final bool isPortrait;
  final String url;
  final String created;
  final List<MomentDto> more;

  const MomentDetailsDto({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    this.image,
    this.video,
    this.videoUrl,
    this.embedSrc,
    this.isPortrait = false,
    required this.url,
    required this.created,
    required this.more,
  });

  factory MomentDetailsDto.fromJson(Map<String, dynamic> json) {
    final videoEmbed = json['video_embed'] as Map<String, dynamic>?;
    return MomentDetailsDto(
      id: json['id'] as int? ?? 0,
      kind: json['kind'] as String? ?? 'photo',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      image: json['image'] as String?,
      video: json['video'] as String?,
      videoUrl: json['video_url'] as String?,
      embedSrc: videoEmbed?['src'] as String?,
      isPortrait: videoEmbed?['portrait'] as bool? ?? false,
      url: json['url'] as String? ?? '',
      created: json['created'] as String? ?? '',
      more:
          (json['more'] as List<dynamic>?)
              ?.map((e) => MomentDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  MomentDetailsEntity toDomain() {
    final momentKind = kind.toLowerCase() == 'video'
        ? MomentKind.video
        : MomentKind.photo;

    final effectiveVideoUrl = (video != null && video!.isNotEmpty)
        ? video
        : videoUrl;

    return MomentDetailsEntity(
      id: id,
      kind: momentKind,
      title: title,
      description: description,
      imageUrl: image,
      videoUrl: effectiveVideoUrl,
      embedSrc: embedSrc,
      isPortrait: isPortrait,
      webUrl: url,
      created: created,
      moreMoments: more.map((m) {
        final k = m.kind.toLowerCase() == 'video'
            ? MomentKind.video
            : MomentKind.photo;
        final mEffectiveVideo = (m.video != null && m.video!.isNotEmpty)
            ? m.video
            : m.videoUrl;
        return MomentFeedItemEntity(
          id: m.id,
          kind: k,
          title: m.title,
          description: m.description,
          imageUrl: m.image,
          videoUrl: mEffectiveVideo,
          embedSrc: m.embedSrc,
          isPortrait: m.isPortrait,
          webUrl: m.url,
          created: m.created,
        );
      }).toList(),
    );
  }

  @override
  List<Object?> get props => [
    id,
    kind,
    title,
    description,
    image,
    video,
    videoUrl,
    embedSrc,
    isPortrait,
    url,
    created,
    more,
  ];
}
