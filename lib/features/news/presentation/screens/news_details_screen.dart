import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hekayat_3al_raf/core/di/dependency_injection.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';
import 'package:hekayat_3al_raf/core/theming/font_manager.dart';
import 'package:hekayat_3al_raf/core/widgets/app_cached_network_image.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_details_cubit.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_details_state.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/widgets/story_detail_header.dart';
import 'package:hekayat_3al_raf/features/podcast/presentation/widgets/podcast_smart_video_player_card.dart';

class NewsDetailsScreen extends StatelessWidget {
  final int newsId;

  const NewsDetailsScreen({super.key, required this.newsId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NewsDetailsCubit>(
      create: (context) => getIt<NewsDetailsCubit>()..loadNewsDetails(newsId),
      child: const _NewsDetailsView(),
    );
  }
}

class _NewsDetailsView extends StatelessWidget {
  const _NewsDetailsView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            StoryDetailHeader(onBackTap: () => Navigator.of(context).pop()),
            Expanded(
              child: BlocBuilder<NewsDetailsCubit, NewsDetailsState>(
                builder: (context, state) {
                  if (state.status == NewsDetailsStatus.loading ||
                      state.status == NewsDetailsStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.gold,
                      ),
                    );
                  }

                  if (state.status == NewsDetailsStatus.failure ||
                      state.newsItem == null) {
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

                  final item = state.newsItem!;
                  final dateText = item.created.isNotEmpty
                      ? item.created.split('T').first
                      : '';

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Badge & Date
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    ColorManager.gold.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(16.r),
                                border: Border.all(
                                  color: ColorManager.gold
                                      .withValues(alpha: 0.5),
                                ),
                              ),
                              child: Text(
                                'home.news_kicker'.tr(),
                                style: AppFonts.alexandria(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorManager.goldLight,
                                ),
                              ),
                            ),
                            if (dateText.isNotEmpty) ...[
                              SizedBox(width: 10.w),
                              Icon(
                                CupertinoIcons.calendar,
                                size: 12.sp,
                                color: ColorManager.paper400,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                dateText,
                                style: AppFonts.ibmPlexSansArabic(
                                  fontSize: 11.sp,
                                  color: ColorManager.paper400,
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 12.h),

                        // 2. Title
                        Text(
                          item.title,
                          style: AppFonts.alexandria(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorManager.paper100,
                            height: 1.35,
                          ),
                        ),
                        SizedBox(height: 14.h),

                        // 3. Video Player or Cover Image
                        if (item.videoUrl != null &&
                            item.videoUrl!.isNotEmpty)
                          PodcastSmartVideoPlayerCard(
                            videoUrl: item.videoUrl!,
                            title: item.title,
                            thumbnailUrl: item.imageUrl ?? '',
                          )
                        else if (item.imageUrl != null &&
                            item.imageUrl!.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: AppCachedNetworkImage(
                              imageUrl: item.imageUrl!,
                              fit: BoxFit.cover,
                              memCacheWidth: 720,
                            ),
                          ),

                        // 4. Description
                        if (item.description.isNotEmpty) ...[
                          SizedBox(height: 16.h),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              color: ColorManager.primaryLight,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: ColorManager.goldLight
                                    .withValues(alpha: 0.15),
                              ),
                            ),
                            child: Text(
                              item.description,
                              style: AppFonts.ibmPlexSansArabic(
                                fontSize: 13.sp,
                                color: ColorManager.paper200,
                                height: 1.7,
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: 24.h),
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
}
