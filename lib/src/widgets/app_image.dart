import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/http/http_client.dart';

class AppImage {
  static Image asset(
    String fileName, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Alignment alignment = Alignment.center,
  }) {
    return Image.asset(
      'assets/images/$fileName',
      package: 'dex',
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
    );
  }

  static Widget packageAsset(
    String assetPath, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    Alignment alignment = Alignment.center,
  }) {
    final String normalizedPath = assetPath.trim();
    if (_isSvgPath(normalizedPath)) {
      return SvgPicture.asset(
        normalizedPath,
        package: 'dex',
        width: width,
        height: height,
        fit: fit,
      );
    }

    return Image.asset(
      normalizedPath,
      package: 'dex',
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
    );
  }

  static Widget network(
    String url, {
    double? width,
    double? height,
    BoxFit? fit,
    Alignment? alignment,
    Widget? placeholder,
    Widget? errorWidget,
    VoidCallback? onImageLoaded,
    Duration? fadeInDuration,
  }) {
    final String? normalizedUrl = normalizeNetworkUrl(url);
    if (normalizedUrl == null) {
      if (errorWidget != null) {
        return Container(
          constraints: BoxConstraints.expand(width: width, height: height),
          child: errorWidget,
        );
      }
      return SizedBox(width: width, height: height);
    }
    if (_isSvgPath(normalizedUrl) || normalizedUrl.contains('hyperliquid')) {
      return SvgPicture.network(
        normalizedUrl,
        width: width,
        height: height,
        fit: fit ?? BoxFit.cover,
      );
    }

    return CachedNetworkImage(
      imageUrl: normalizedUrl,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment ?? Alignment.center,
      fadeInDuration: fadeInDuration ?? const Duration(milliseconds: 500),
      errorWidget: errorWidget != null
          ? (BuildContext context, String url, Object error) {
              return errorWidget;
            }
          : null,
      placeholder: placeholder != null
          ? (BuildContext context, String url) {
              return placeholder;
            }
          : null,
      imageBuilder:
          (BuildContext context, ImageProvider<Object> imageProvider) {
            if (onImageLoaded != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                onImageLoaded();
              });
            }
            return Image(
              image: imageProvider,
              width: width,
              height: height,
              fit: fit,
              alignment: alignment ?? Alignment.center,
            );
          },
    );
  }

  static String? normalizeNetworkUrl(String? url) {
    if (url == null) {
      return null;
    }
    final String normalized = url.trim();
    if (normalized.isEmpty) {
      return null;
    }

    final Uri? uri = Uri.tryParse(normalized);
    if (uri == null) {
      return null;
    }

    if (uri.hasScheme) {
      return normalized;
    }

    if (normalized.startsWith('//')) {
      return 'https:$normalized';
    }

    if (normalized.startsWith('/')) {
      return Uri.parse(http.options.baseUrl).resolve(normalized).toString();
    }

    return normalized;
  }

  static bool isPackageAssetPath(String? path) {
    if (path == null) {
      return false;
    }
    final String normalized = path.trim();
    if (normalized.isEmpty) {
      return false;
    }
    final Uri? uri = Uri.tryParse(normalized);
    if (uri == null) {
      return false;
    }
    return !uri.hasScheme && normalized.startsWith('assets/');
  }

  static bool _isSvgPath(String url) {
    final Uri? uri = Uri.tryParse(url);
    if (uri == null) {
      return false;
    }
    return uri.path.toLowerCase().endsWith('.svg');
  }

  static Widget svg(
    String fileName, {
    double? width,
    double? height,
    Color? color,
    BoxFit fit = BoxFit.cover,
  }) {
    return SvgPicture.asset(
      'assets/svgs/$fileName',
      package: 'dex',
      width: width,
      height: height,
      fit: fit,
      colorFilter: color != null
          ? ColorFilter.mode(color, BlendMode.srcIn)
          : null,
    );
  }
}
