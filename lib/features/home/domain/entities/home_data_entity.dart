import 'package:equatable/equatable.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_hero_slide.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_story_entity.dart';

/// Aggregated Root Entity for the Home Feed.
/// Combines all home screen sections in a single immutable payload.
class HomeDataEntity extends Equatable {
  final List<HomeHeroSlide> heroSlides;
  final FeaturedStoryEntity? featuredStory;
  final List<StoryFeedItem> topStories;
  final List<AmbassadorFeedItem> ambassadors;
  final List<RegionArchiveItem> regions;
  final List<PodcastEpisodeEntity> podcastEpisodes;
  final List<MomentFeedItemEntity> moments;
  final List<MomentFeedItemEntity> theater;
  final List<NewsFeedItemEntity> news;

  const HomeDataEntity({
    required this.heroSlides,
    this.featuredStory,
    required this.topStories,
    required this.ambassadors,
    required this.regions,
    this.podcastEpisodes = const [],
    this.moments = const [],
    this.theater = const [],
    this.news = const [],
  });

  @override
  List<Object?> get props => [
        heroSlides,
        featuredStory,
        topStories,
        ambassadors,
        regions,
        podcastEpisodes,
        moments,
        theater,
        news,
      ];
}

