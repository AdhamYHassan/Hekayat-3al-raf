import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';

/// Reusable circular share button for detail screens (Moments, Theater, Podcast).
/// Uses [Builder] around [InkWell] so `sharePositionOrigin` receives the button's
/// exact [RenderBox] bounds on iPad without crashing.
class AppShareIconButton extends StatelessWidget {
  final void Function(BuildContext buttonContext) onTap;

  const AppShareIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (buttonContext) {
        return InkWell(
          onTap: () => onTap(buttonContext),
          borderRadius: BorderRadius.circular(20.r),
          child: Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: ColorManager.primaryDark.withValues(alpha: 0.6),
              shape: BoxShape.circle,
              border: Border.all(
                color: ColorManager.gold.withValues(alpha: 0.35),
              ),
            ),
            child: Icon(
              CupertinoIcons.share,
              color: ColorManager.goldLight,
              size: 18.sp,
            ),
          ),
        );
      },
    );
  }
}
