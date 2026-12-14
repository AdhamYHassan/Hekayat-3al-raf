import 'package:equatable/equatable.dart';

class RegionDetailsEntity extends Equatable {
  final String slug;
  final String title;
  final String places;
  final String description;
  final String imageUrl;
  final String videoUrl;
  final String? embedSrc;
  final bool isPortrait;
  final bool isIllustrative;

  const RegionDetailsEntity({
    required this.slug,
    required this.title,
    required this.places,
    required this.description,
    required this.imageUrl,
    this.videoUrl = '',
    this.embedSrc,
    this.isPortrait = false,
    this.isIllustrative = true,
  });

  bool get hasVideo =>
      videoUrl.isNotEmpty || (embedSrc != null && embedSrc!.isNotEmpty);

  @override
  List<Object?> get props => [
        slug,
        title,
        places,
        description,
        imageUrl,
        videoUrl,
        embedSrc,
        isPortrait,
        isIllustrative,
      ];
}
