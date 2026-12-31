import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

enum LinkOpenStatus {
  opened,
  offlineCopied,
  invalidUrl,
  launchFailedCopied,
}

/// Checks internet availability and opens verified external links in the
/// system browser. Falls back safely to copying the URL when offline so all
/// core Sourceva features remain completely usable offline.
class ExternalLinkService {
  const ExternalLinkService({
    this.connectivityCheck,
    this.urlOpener,
    this.clipboardWriter,
  });

  final Future<bool> Function(String host)? connectivityCheck;
  final Future<bool> Function(Uri uri)? urlOpener;
  final Future<void> Function(String text)? clipboardWriter;

  static bool isValidExternalUri(Uri? uri) {
    if (uri == null || uri.host.isEmpty) {
      return false;
    }
    return uri.scheme == 'https' || uri.scheme == 'http';
  }

  Future<bool> hasInternetConnection({
    String host = 'example.com',
    Duration timeout = const Duration(seconds: 3),
  }) async {
    final customCheck = connectivityCheck;
    if (customCheck != null) {
      return customCheck(host);
    }

    try {
      final result = await InternetAddress.lookup(host).timeout(timeout);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<LinkOpenStatus> openUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    final uri = Uri.tryParse(trimmed);
    if (!isValidExternalUri(uri)) {
      return LinkOpenStatus.invalidUrl;
    }

    final isOnline = await hasInternetConnection(host: uri!.host);
    if (!isOnline) {
      await _copy(trimmed);
      return LinkOpenStatus.offlineCopied;
    }

    try {
      final opener = urlOpener;
      final launched = opener != null
          ? await opener(uri)
          : await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (launched) {
        return LinkOpenStatus.opened;
      }
    } catch (_) {
      // Fall through to safe copy fallback below.
    }

    await _copy(trimmed);
    return LinkOpenStatus.launchFailedCopied;
  }

  Future<void> openWithFeedback(BuildContext context, String rawUrl) async {
    final status = await openUrl(rawUrl);
    if (!context.mounted) {
      return;
    }

    final String message;
    switch (status) {
      case LinkOpenStatus.opened:
        message = 'Opening official link in your browser...';
      case LinkOpenStatus.offlineCopied:
        message =
            'You are offline. Link copied so you can open it when connected.';
      case LinkOpenStatus.launchFailedCopied:
        message = 'Could not open browser. Official link copied instead.';
      case LinkOpenStatus.invalidUrl:
        message = 'Invalid external link address.';
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
        ),
      );
  }

  Future<void> _copy(String text) async {
    final writer = clipboardWriter;
    if (writer != null) {
      await writer(text);
      return;
    }
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } catch (_) {
      // Ignore clipboard failures in restricted environments.
    }
  }
}
