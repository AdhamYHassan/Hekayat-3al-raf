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
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_list_cubit.dart';
import 'package:hekayat_3al_raf/features/news/presentation/bloc/news_list_state.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/widgets/story_detail_header.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NewsListCubit>(
      create: (context) => getIt<NewsListCubit>()..loadNews(),
      child: const _NewsView(),
    );
  }
}

class _NewsView extends StatelessWidget {
  const _NewsView();

  bool _onScrollNotification(
    ScrollNotification notification,
    BuildContext context,
  ) {
    if (notification is ScrollUpdateNotification) {
      final metrics = notification.metrics;
      if (metrics.pixels >= metrics.maxScrollExtent * 0.85) {
        context.read<NewsListCubit>().loadMoreNews();
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            StoryDetailHeader(onBackTap: () => Navigator.of(context).pop()),
            Expanded(
              child: BlocBuilder<NewsListCubit, NewsListState>(
                builder: (context, state) {
                  if (state.status == NewsListStatus.loading ||
                      state.status == NewsListStatus.initial) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.gold,
                      ),
                    );
                  }

                  if (state.status == NewsListStatus.failure &&
                      state.news.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.errorMessage ?? 'common.server_error'.tr(),
                              textAlign: TextAlign.center,
                              style: AppFonts.ibmPlexSansArabic(
                                color: ColorManager.paper200,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<NewsListCubit>()
                                  .loadNews(isRefresh: true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.gold,
                                foregroundColor: ColorManager.primaryDark,
                              ),
                              child: Text('common.retry'.tr()),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (state.news.isEmpty) {
                    return Center(
                      child: Text(
                        'common.no_data'.tr(),
                        style: AppFonts.ibmPlexSansArabic(
                          color: ColorManager.paper200,
                          fontSize: 14.sp,
                        ),
                      ),
                    );
                  }

                  return NotificationListener<ScrollNotification>(
                    onNotification: (notification) =>
                        _onScrollNotification(notification, context),
                    child: RefreshIndicator(
                      color: ColorManager.gold,
                      backgroundColor: ColorManager.primaryLight,
                      onRefresh: () => context
                          .read<NewsListCubit>()
                          .loadNews(isRefresh: true),
                      child: ListView.separated(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 14.h,
                        ),
                        itemCount:
                            state.news.length + (state.isLoadingMore ? 1 : 0),
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          if (index >= state.news.length) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: ColorManager.gold,
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          }

                          final item = state.news[index];
                          final dateText = item.created.isNotEmpty
                              ? item.created.split('T').first
                              : '';

                          return InkWell(
                            onTap: () {
                              context.push(
                                Routes.newsDetails,
                                extra: {'id': item.id},
                              );
                            },
                            borderRadius: BorderRadius.circular(12.r),
                            child: Container(
                              padding: EdgeInsets.all(10.w),
                              decoration: BoxDecoration(
                                color: ColorManager.primaryLight,
                                borderRadius: BorderRadius.circular(12.r),
                                border: Border.all(
                                  color: ColorManager.gold
                                      .withValues(alpha: 0.2),
                                ),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.r),
                                    child: SizedBox(
                                      width: 112.w,
                                      height: 76.h,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          if (item.imageUrl != null &&
                                              item.imageUrl!.isNotEmpty)
                                            AppCachedNetworkImage(
                                              imageUrl: item.imageUrl!,
                                              fit: BoxFit.cover,
                                              memCacheWidth: 240,
                                              memCacheHeight: 160,
                                            )
                                          else
                                            Container(
                                              decoration: const BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    ColorManager.primary,
                                                    ColorManager.primaryDark,
                                                  ],
                                                ),
                                              ),
                                            ),
                                          if (item.videoUrl != null &&
                                              item.videoUrl!.isNotEmpty)
                                            Center(
                                              child: Container(
                                                width: 32.w,
                                                height: 32.w,
                                                decoration: BoxDecoration(
                                                  color: ColorManager
                                                      .primaryDark
                                                      .withValues(alpha: 0.8),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color:
                                                        ColorManager.goldLight,
                                                  ),
                                                ),
                                                child: Icon(
                                                  CupertinoIcons
                                                      .play_arrow_solid,
                                                  size: 14.sp,
                                                  color:
                                                      ColorManager.goldLight,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          item.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppFonts.alexandria(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w700,
                                            color: ColorManager.paper100,
                                            height: 1.3,
                                          ),
                                        ),
                                        if (dateText.isNotEmpty) ...[
                                          SizedBox(height: 6.h),
                                          Row(
                                            children: [
                                              Icon(
                                                CupertinoIcons.calendar,
                                                size: 11.sp,
                                                color: ColorManager.paper400,
                                              ),
                                              SizedBox(width: 4.w),
                                              Text(
                                                dateText,
                                                style:
                                                    AppFonts.ibmPlexSansArabic(
                                                  fontSize: 10.sp,
                                                  color: ColorManager.paper400,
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
                            ),
                          );
                        },
                      ),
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
