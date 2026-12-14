import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:in_app_update/in_app_update.dart';

/// Helper service for Google Play In-App Updates.
///
/// Ensures compliance with Clean Architecture by isolating external
/// Play Core platform channel calls. Safe across non-Android platforms.
class InAppUpdateHelper {
  InAppUpdateHelper._();

  /// Checks for a Google Play update and triggers an immediate update.
  /// Returns `true` if an update is available but the user denied/cancelled it
  /// (or immediate update is disallowed), so the UI can show a blocking dialog.
  static Future<bool> checkForUpdate() async {
    // In-app update is strictly an Android Play Store feature
    if (kIsWeb || !Platform.isAndroid) return false;

    try {
      final updateInfo = await InAppUpdate.checkForUpdate();

      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        if (updateInfo.immediateUpdateAllowed) {
          final result = await InAppUpdate.performImmediateUpdate();
          return result != AppUpdateResult.success;
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('[InAppUpdateHelper] Update check skipped or failed: $e');
      return false;
    }
  }
}
