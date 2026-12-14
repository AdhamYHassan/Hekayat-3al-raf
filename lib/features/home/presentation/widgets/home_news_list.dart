import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';
import 'package:hekayat_3al_raf/core/theming/font_manager.dart';
import 'package:hekayat_3al_raf/core/widgets/app_cached_network_image.dart';
import 'package:hekayat_3al_raf/features/home/domain/entities/home_extra_entities.dart';

/// Horizontal list of platform news videos styled consistently with [HomePodcastList].
class HomeNewsList extends StatelessWidget {
  final List<NewsFeedItemEntity> news;
  final ValueChanged<NewsFeedItemEntity> onNewsTap;

  const HomeNewsList({
    super.key,
    required this.news,
    required this.onNewsTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 205.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemCount: news.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final item = news[index];
          final dateText =
              item.created.isNotEmpty ? item.created.split('T').first : '';

          return InkWell(
            onTap: () => onNewsTap(item),
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox(
              width: 180.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 124.h,
                    decoration: BoxDecoration(
                      color: ColorManager.primaryLight,
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: ColorManager.gold.withValues(alpha: 0.2),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7.r),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (item.imageUrl != null &&
                              item.imageUrl!.isNotEmpty)
                            AppCachedNetworkImage(
                              imageUrl: item.imageUrl!,
                              fit: BoxFit.cover,
                              memCacheWidth: 360,
                              memCacheHeight: 248,
                            )
                          else
                            Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    ColorManager.primaryLight,
                                    ColorManager.primaryDark,
                                  ],
                                ),
                              ),
                            ),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Color(0x99220610),
                                ],
                              ),
                            ),
                          ),
                          if (item.videoUrl != null &&
                              item.videoUrl!.isNotEmpty)
                            Center(
                              child: Container(
                                width: 38.w,
                                height: 38.w,
                                decoration: BoxDecoration(
                                  color: ColorManager.primaryDark
                                      .withValues(alpha: 0.78),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: ColorManager.goldLight,
                                    width: 1.2,
                                  ),
                                ),
                                child: Icon(
                                  CupertinoIcons.play_arrow_solid,
                                  size: 16.sp,
                                  color: ColorManager.goldLight,
                                ),
                              ),
                            ),
                          PositionedDirectional(
                            top: 8.h,
                            start: 8.w,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManager.primaryDark
                                    .withValues(alpha: 0.8),
                                borderRadius: BorderRadius.circular(4.r),
                                border: Border.all(
                                  color: ColorManager.gold
                                      .withValues(alpha: 0.35),
                                  width: 0.8,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    CupertinoIcons.videocam_fill,
                                    size: 10.sp,
                                    color: ColorManager.gold,
                                  ),
                                  SizedBox(width: 3.w),
                                  Text(
                                    'home.news_video_badge'.tr(),
                                    style: AppFonts.ibmPlexSansArabic(
                                      fontSize: 9.sp,
                                      fontWeight: FontWeight.w600,
                                      color: ColorManager.goldLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.alexandria(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: ColorManager.paper100,
                      height: 1.3,
                    ),
                  ),
                  if (dateText.isNotEmpty) ...[
                    SizedBox(height: 4.h),
                    Text(
                      dateText,
                      style: AppFonts.ibmPlexSansArabic(
                        fontSize: 10.sp,
                        color: ColorManager.paper400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
