import 'package:flutter/widgets.dart';
import 'package:share_plus/share_plus.dart';

/// Centralized facade over [SharePlus] to keep UI screens decoupled
/// from third-party sharing APIs and safely handle iPad popover origins.
abstract final class AppShareHelper {
  /// Shares a text message (and optional subject) via the native share sheet.
  static Future<void> shareText({
    required BuildContext context,
    required String text,
    String? subject,
  }) async {
    final origin = _resolveShareOrigin(context);
    await SharePlus.instance.share(
      ShareParams(text: text, subject: subject, sharePositionOrigin: origin),
    );
  }

  /// Resolves the anchor [Rect] required on iPad to avoid popover crashes.
  static Rect? _resolveShareOrigin(BuildContext context) {
    final renderObject = context.findRenderObject();
    if (renderObject is RenderBox && renderObject.hasSize) {
      return renderObject.localToGlobal(Offset.zero) & renderObject.size;
    }
    return null;
  }
}
