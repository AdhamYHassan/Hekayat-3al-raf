import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:hekayat_3al_raf/core/theming/colors_manager.dart';
import 'package:hekayat_3al_raf/core/theming/font_manager.dart';
import 'package:hekayat_3al_raf/core/widgets/app_cached_network_image.dart';
import 'package:hekayat_3al_raf/features/stories/presentation/widgets/story_video_player_card.dart';

/// Smart Video Surface that dynamically routes between:
/// 1. Native High-Performance Video Player (`StoryVideoPlayerCard`) for Direct MP4 & Google Drive Streams.
/// 2. Responsive Web Embed (`WebViewWidget`) for YouTube, Instagram, Vimeo, and Web Iframes.
///
/// Complies with Apple App Store and Google Play video playback policies.
class PodcastSmartVideoPlayerCard extends StatefulWidget {
  final String videoUrl;
  final String? embedSrc;
  final bool isPortrait;
  final String title;
  final String thumbnailUrl;

  const PodcastSmartVideoPlayerCard({
    super.key,
    required this.videoUrl,
    this.embedSrc,
    this.isPortrait = false,
    required this.title,
    required this.thumbnailUrl,
  });

  @override
  State<PodcastSmartVideoPlayerCard> createState() =>
      _PodcastSmartVideoPlayerCardState();
}

class _PodcastSmartVideoPlayerCardState
    extends State<PodcastSmartVideoPlayerCard> {
  WebViewController? _webViewController;
  bool _isPlayingEmbed = false;
  bool _isLoadingEmbed = false;
  bool _driveNativeFailed = false;
  bool _directNativeFailed = false;

  @override
  void didUpdateWidget(covariant PodcastSmartVideoPlayerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoUrl != widget.videoUrl ||
        oldWidget.embedSrc != widget.embedSrc) {
      _webViewController = null;
      _isPlayingEmbed = false;
      _isLoadingEmbed = false;
      _driveNativeFailed = false;
      _directNativeFailed = false;
    }
  }

  @override
  void dispose() {
    _webViewController = null;
    super.dispose();
  }

  /// Extracts Google Drive File ID if URL is from drive.google.com
  String? get _driveFileId {
    final urls = [widget.videoUrl, widget.embedSrc ?? ''];
    for (final candidate in urls) {
      if (candidate.isEmpty) continue;
      final uri = Uri.tryParse(candidate);
      if (uri != null && uri.host.contains('drive.google.com')) {
        if (uri.path.contains('/file/d/')) {
          final segments = uri.path.split('/file/d/');
          if (segments.length > 1) {
            return segments.last.split('/').first.split('?').first;
          }
        }
        if (uri.queryParameters.containsKey('id')) {
          return uri.queryParameters['id'];
        }
      }
    }
    return null;
  }

  /// Resolves the streamable URL for Google Drive files
  String? get _googleDriveStreamUrl {
    final fileId = _driveFileId;
    if (fileId != null && fileId.isNotEmpty) {
      return 'https://drive.usercontent.google.com/download?id=$fileId&export=download&confirm=t';
    }
    return null;
  }

  bool get _isYouTube {
    final url = widget.videoUrl.toLowerCase();
    final embed = (widget.embedSrc ?? '').toLowerCase();
    return url.contains('youtube.com') ||
        url.contains('youtu.be') ||
        embed.contains('youtube');
  }

  String get _externalButtonLabel {
    if (_isYouTube) {
      return 'podcast.open_youtube'.tr();
    }
    return 'podcast.open_external'.tr();
  }

  /// Determines if video must be loaded via Web Iframe (e.g., YouTube, Instagram, Vimeo).
  /// Google Drive files can be streamed natively!
  bool get _requiresWebEmbed {
    if (_driveFileId != null) {
      return false; // Route Google Drive to native video player streaming
    }
    if (widget.embedSrc != null && widget.embedSrc!.isNotEmpty) {
      return true;
    }
    final url = widget.videoUrl.toLowerCase();
    return url.contains('youtube.com') ||
        url.contains('youtu.be') ||
        url.contains('instagram.com') ||
        url.contains('vimeo.com') ||
        url.contains('facebook.com');
  }

  String get _effectiveEmbedUrl {
    if (widget.embedSrc != null && widget.embedSrc!.isNotEmpty) {
      return widget.embedSrc!;
    }
    final uri = Uri.tryParse(widget.videoUrl);
    if (uri != null) {
      if (uri.host.contains('youtu.be')) {
        final id = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
        return 'https://www.youtube-nocookie.com/embed/$id';
      }
      if (uri.queryParameters.containsKey('v')) {
        return 'https://www.youtube-nocookie.com/embed/${uri.queryParameters['v']}';
      }
      if (uri.path.contains('/live/')) {
        final id = uri.path.split('/live/').last.split('?').first;
        return 'https://www.youtube-nocookie.com/embed/$id';
      }
    }
    if (_driveFileId != null) {
      return 'https://drive.google.com/file/d/$_driveFileId/preview';
    }
    return widget.videoUrl;
  }

  static String buildEmbedHtml(String iframeSrc) => '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <meta name="referrer" content="strict-origin-when-cross-origin">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html, body { width: 100%; height: 100%; background-color: #000; overflow: hidden; }
    iframe { width: 100%; height: 100%; border: none; }
  </style>
</head>
<body>
  <iframe
    src="$iframeSrc"
    title="Video player"
    frameborder="0"
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
    referrerpolicy="strict-origin-when-cross-origin"
    allowfullscreen>
  </iframe>
</body>
</html>
''';

  static String _buildDirectVideoHtml(String videoUrl) {
    final safeSrc = const HtmlEscape().convert(videoUrl);
    return '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    html, body { width: 100%; height: 100%; background-color: #000; overflow: hidden; }
    video { width: 100%; height: 100%; object-fit: contain; background-color: #000; }
  </style>
</head>
<body>
  <video src="$safeSrc" controls playsinline autoplay></video>
</body>
</html>
''';
  }

  void _startEmbedPlayback() {
    final embedUrl = _effectiveEmbedUrl;
    final sep = embedUrl.contains('?') ? '&' : '?';
    final isYt = embedUrl.contains('youtube') || embedUrl.contains('youtu.be');
    final iframeSrc = isYt
        ? '$embedUrl${sep}autoplay=1&playsinline=1&enablejsapi=1&origin=https://hekayat3alraf.com'
        : embedUrl;

    _loadWebViewHtml(buildEmbedHtml(iframeSrc));
  }

  void _startDirectVideoWebFallback() {
    _loadWebViewHtml(_buildDirectVideoHtml(widget.videoUrl));
  }

  void _loadWebViewHtml(String htmlContent) {
    setState(() {
      _isPlayingEmbed = true;
      _isLoadingEmbed = true;
    });

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoadingEmbed = false);
          },
          onWebResourceError: (_) {
            if (mounted) setState(() => _isLoadingEmbed = false);
          },
        ),
      )
      ..loadHtmlString(htmlContent, baseUrl: 'https://hekayat3alraf.com');
  }

  Future<void> _openExternalLink() async {
    final uri = Uri.tryParse(widget.videoUrl);
    if (uri != null) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Google Drive: Try native streaming first, auto-fallback to Drive WebView on unsupported formats/errors.
    final driveStreamUrl = _googleDriveStreamUrl;
    if (driveStreamUrl != null && !_driveNativeFailed) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StoryVideoPlayerCard(
            videoUrl: driveStreamUrl,
            title: widget.title,
            onPlaybackError: () {
              if (!mounted || _driveNativeFailed) return;
              setState(() => _driveNativeFailed = true);
            },
          ),
          SizedBox(height: 8.h),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: _openExternalLink,
              icon: Icon(
                CupertinoIcons.arrow_up_right_square,
                size: 14.sp,
                color: ColorManager.goldLight,
              ),
              label: Text(
                _externalButtonLabel,
                style: AppFonts.ibmPlexSansArabic(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorManager.goldLight,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (driveStreamUrl == null &&
        !_requiresWebEmbed &&
        !_directNativeFailed &&
        widget.videoUrl.isNotEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StoryVideoPlayerCard(
            videoUrl: widget.videoUrl,
            title: widget.title,
            onPlaybackError: () {
              if (!mounted || _directNativeFailed) return;
              setState(() => _directNativeFailed = true);
              _startDirectVideoWebFallback();
            },
          ),
          SizedBox(height: 8.h),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: _openExternalLink,
              icon: Icon(
                CupertinoIcons.arrow_up_right_square,
                size: 14.sp,
                color: ColorManager.goldLight,
              ),
              label: Text(
                _externalButtonLabel,
                style: AppFonts.ibmPlexSansArabic(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: ColorManager.goldLight,
                ),
              ),
            ),
          ),
        ],
      );
    }

    final playerHeight = widget.isPortrait ? 440.h : 220.h;

    // 2. Web Embed Surface (YouTube, Instagram, Vimeo)
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: playerHeight,
          decoration: BoxDecoration(
            color: ColorManager.primaryLight,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_isPlayingEmbed && _webViewController != null)
                  WebViewWidget(controller: _webViewController!)
                else ...[
                  AppCachedNetworkImage(
                    imageUrl: widget.thumbnailUrl,
                    fit: BoxFit.cover,
                    memCacheWidth: 720,
                    memCacheHeight: widget.isPortrait ? 880 : 440,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0xCC220610),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _driveNativeFailed
                            ? _openFullscreenEmbed
                            : _startEmbedPlayback,
                        borderRadius: BorderRadius.circular(32.r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: ColorManager.primary.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(32.r),
                            border: Border.all(
                              color: ColorManager.goldLight,
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.4),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                CupertinoIcons.play_arrow_solid,
                                size: 18.sp,
                                color: ColorManager.goldLight,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                'podcast.watch_episode'.tr(),
                                style: AppFonts.alexandria(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w700,
                                  color: ColorManager.goldLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                if (_isLoadingEmbed)
                  const Center(
                    child: CircularProgressIndicator(
                      color: ColorManager.gold,
                      strokeWidth: 2,
                    ),
                  ),
              ],
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: _openExternalLink,
            icon: Icon(
              CupertinoIcons.arrow_up_right_square,
              size: 14.sp,
              color: ColorManager.goldLight,
            ),
            label: Text(
              _externalButtonLabel,
              style: AppFonts.ibmPlexSansArabic(
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
                color: ColorManager.goldLight,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _openFullscreenEmbed() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _FullscreenEmbedPlayerScreen(
          embedUrl: _effectiveEmbedUrl,
          title: widget.title,
        ),
      ),
    );
  }
}

class _FullscreenEmbedPlayerScreen extends StatefulWidget {
  final String embedUrl;
  final String title;

  const _FullscreenEmbedPlayerScreen({
    required this.embedUrl,
    required this.title,
  });

  @override
  State<_FullscreenEmbedPlayerScreen> createState() =>
      _FullscreenEmbedPlayerScreenState();
}

class _FullscreenEmbedPlayerScreenState
    extends State<_FullscreenEmbedPlayerScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    final html = _PodcastSmartVideoPlayerCardState.buildEmbedHtml(
      widget.embedUrl,
    );
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
          onWebResourceError: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
        ),
      )
      ..loadHtmlString(html, baseUrl: 'https://hekayat3alraf.com');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: ColorManager.primaryDark,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            CupertinoIcons.xmark,
            color: ColorManager.goldLight,
          ),
        ),
        title: widget.title.isNotEmpty
            ? Text(
                widget.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.alexandria(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.paper100,
                ),
              )
            : null,
      ),
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(
                  color: ColorManager.gold,
                  strokeWidth: 2,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
