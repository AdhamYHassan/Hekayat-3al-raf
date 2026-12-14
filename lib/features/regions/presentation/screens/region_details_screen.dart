import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hekayat_3al_raf/core/di/dependency_injection.dart';
import 'package:hekayat_3al_raf/core/routing/routes.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';
import 'package:hekayat_3al_raf/core/theming/font_manager.dart';
import 'package:hekayat_3al_raf/core/widgets/app_cached_network_image.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';
import 'package:hekayat_3al_raf/features/home/presentation/bloc/home_cubit.dart';
import 'package:hekayat_3al_raf/features/home/presentation/bloc/home_state.dart';
import 'package:hekayat_3al_raf/features/podcast/presentation/widgets/podcast_smart_video_player_card.dart';
import 'package:hekayat_3al_raf/features/regions/domain/entities/region_details_entity.dart';
import 'package:hekayat_3al_raf/features/regions/presentation/bloc/region_details_cubit.dart';
import 'package:hekayat_3al_raf/features/regions/presentation/bloc/region_details_state.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/widgets/story_detail_header.dart';

class RegionDetailsScreen extends StatelessWidget {
  final String regionSlug;

  const RegionDetailsScreen({super.key, required this.regionSlug});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RegionDetailsCubit>(
      create: (context) =>
          getIt<RegionDetailsCubit>()..loadRegionDetails(regionSlug),
      child: const _RegionDetailsView(),
    );
  }
}

class _RegionDetailsView extends StatelessWidget {
  const _RegionDetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            StoryDetailHeader(onBackTap: () => Navigator.of(context).pop()),
            Expanded(
              child: BlocBuilder<RegionDetailsCubit, RegionDetailsState>(
                builder: (context, state) {
                  if (state.status == RegionDetailsStatus.loading ||
                      state.status == RegionDetailsStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.gold,
                      ),
                    );
                  }

                  if (state.status == RegionDetailsStatus.failure ||
                      state.region == null) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Text(
                          state.errorMessage ?? 'common.server_error'.tr(),
                          textAlign: TextAlign.center,
                          style: AppFonts.ibmPlexSansArabic(
                            color: ColorManager.paper200,
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    );
                  }

                  final region = state.region!;
                  final otherRegions = _getOtherRegions(region.slug);

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Hero Header matching website banner
                        _RegionHeroBanner(region: region),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 20.h,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 2. Video section kicker & title
                              Row(
                                children: [
                                  Container(
                                    width: 20.w,
                                    height: 1.2.h,
                                    color: ColorManager.gold,
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    'regions.video_kicker'.tr(
                                      args: [region.title],
                                    ),
                                    style: AppFonts.ibmPlexSansArabic(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w500,
                                      color: ColorManager.gold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                'regions.video_title'.tr(
                                  args: [region.title],
                                ),
                                style: AppFonts.alexandria(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorManager.paper100,
                                ),
                              ),
                              SizedBox(height: 14.h),

                              // 3. Smart Video Player OR Coming-Soon Card
                              if (region.hasVideo)
                                PodcastSmartVideoPlayerCard(
                                  videoUrl: region.videoUrl,
                                  embedSrc: region.embedSrc,
                                  isPortrait: region.isPortrait,
                                  title: region.title,
                                  thumbnailUrl: region.imageUrl,
                                )
                              else
                                _RegionComingSoonVideoCard(
                                  imageUrl: region.imageUrl,
                                ),

                              // 4. Other Places Section
                              if (otherRegions.isNotEmpty) ...[
                                SizedBox(height: 28.h),
                                Text(
                                  'regions.other_places'.tr(),
                                  style: AppFonts.alexandria(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w700,
                                    color: ColorManager.paper100,
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                SizedBox(
                                  height: 148.h,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: otherRegions.length,
                                    separatorBuilder: (context, index) =>
                                        SizedBox(width: 10.w),
                                    itemBuilder: (context, index) {
                                      final item = otherRegions[index];
                                      return _OtherRegionCard(
                                        region: item,
                                        onTap: () {
                                          context.pushReplacement(
                                            Routes.regionDetails,
                                            extra: {'slug': item.id},
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ],
                              SizedBox(height: 24.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<RegionArchiveItem> _getOtherRegions(String currentSlug) {
    final homeState = getIt<HomeCubit>().state;
    if (homeState is HomeSuccess) {
      return homeState.homeData.regions
          .where((r) => r.id != currentSlug)
          .toList();
    }
    return const [];
  }
}

class _RegionHeroBanner extends StatelessWidget {
  final RegionDetailsEntity region;

  const _RegionHeroBanner({required this.region});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210.h,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (region.imageUrl.isNotEmpty)
            AppCachedNetworkImage(
              imageUrl: region.imageUrl,
              fit: BoxFit.cover,
              memCacheWidth: 750,
            ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x99220610),
                  Color(0xD9220610),
                  Color(0xFF220610),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 16.h,
            left: 16.w,
            right: 16.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'regions.kicker'.tr(),
                  style: AppFonts.ibmPlexSansArabic(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                    color: ColorManager.gold,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'regions.stories_from'.tr(args: [region.title]),
                  style: AppFonts.alexandria(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.paper100,
                    height: 1.25,
                  ),
                ),
                if (region.description.isNotEmpty) ...[
                  SizedBox(height: 6.h),
                  Text(
                    region.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.ibmPlexSansArabic(
                      fontSize: 12.sp,
                      color: ColorManager.paper200.withValues(alpha: 0.9),
                      height: 1.4,
                    ),
                  ),
                ],
                if (region.places.isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        CupertinoIcons.location_solid,
                        size: 12.sp,
                        color: ColorManager.goldLight,
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: Text(
                          region.places,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppFonts.ibmPlexSansArabic(
                            fontSize: 11.sp,
                            color: ColorManager.goldLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionComingSoonVideoCard extends StatelessWidget {
  final String imageUrl;

  const _RegionComingSoonVideoCard({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorManager.primaryLight,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: ColorManager.gold.withValues(alpha: 0.25),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageUrl.isNotEmpty)
              AppCachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                memCacheWidth: 720,
                memCacheHeight: 400,
              ),
            Container(
              color: ColorManager.primaryDark.withValues(alpha: 0.65),
            ),
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: ColorManager.primary.withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ColorManager.goldLight.withValues(alpha: 0.6),
                        ),
                      ),
                      child: Icon(
                        CupertinoIcons.videocam,
                        size: 22.sp,
                        color: ColorManager.goldLight,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'regions.video_coming_soon'.tr(),
                      textAlign: TextAlign.center,
                      style: AppFonts.alexandria(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: ColorManager.paper100,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OtherRegionCard extends StatelessWidget {
  final RegionArchiveItem region;
  final VoidCallback onTap;

  const _OtherRegionCard({
    required this.region,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 120.w,
        decoration: BoxDecoration(
          color: ColorManager.primaryLight,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: ColorManager.gold.withValues(alpha: 0.25),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(9.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppCachedNetworkImage(
                imageUrl: region.photoUrl,
                fit: BoxFit.cover,
                memCacheWidth: 260,
                memCacheHeight: 320,
              ),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color(0xE6220610),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 10.h,
                left: 8.w,
                right: 8.w,
                child: Text(
                  region.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppFonts.alexandria(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: ColorManager.paper100,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
