import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dex/src/widgets/app_image.dart';

void main() {
  test('AppImage normalizes protocol-relative URLs', () {
    expect(
      AppImage.normalizeNetworkUrl('//cdn.example.com/token.png'),
      'https://cdn.example.com/token.png',
    );
  });

  test('AppImage resolves root-relative URLs against HTTP base URL', () {
    expect(
      AppImage.normalizeNetworkUrl('/static/token.png'),
      'https://api.example.invalid/static/token.png',
    );
  });

  test('AppImage keeps absolute URLs unchanged', () {
    expect(
      AppImage.normalizeNetworkUrl('https://cdn.example.com/token.png'),
      'https://cdn.example.com/token.png',
    );
  });

  test('AppImage.asset loads package asset', () {
    final Image image = AppImage.asset('solana.png');

    expect(image.image, isA<AssetImage>());
    final AssetImage provider = image.image as AssetImage;
    expect(provider.assetName, 'assets/images/solana.png');
    expect(provider.package, 'dex');
  });

  test('AppImage.packageAsset loads svg package asset', () {
    final Widget widget = AppImage.packageAsset('assets/svgs/hskswap.svg');

    expect(widget, isA<SvgPicture>());
  });

  test('AppImage detects package asset paths', () {
    expect(AppImage.isPackageAssetPath('assets/svgs/hskswap.svg'), isTrue);
    expect(
      AppImage.isPackageAssetPath('https://example.com/icon.svg'),
      isFalse,
    );
    expect(AppImage.isPackageAssetPath('/assets/svgs/hskswap.svg'), isFalse);
  });

  test('AppImage detects svg URLs with query parameters', () {
    final Widget widget = AppImage.network(
      'https://cdn.example.com/token.svg?size=40',
    );

    expect(widget, isA<SvgPicture>());
  });

  test('AppImage uses cached image for non-svg URLs', () {
    final Widget widget = AppImage.network('https://cdn.example.com/token.png');

    expect(widget, isA<CachedNetworkImage>());
  });

  test('AppImage falls back to error widget when URL is empty', () {
    const Key key = ValueKey<String>('fallback');
    final Widget widget = AppImage.network(
      '',
      errorWidget: const SizedBox(key: key),
    );

    expect(widget, isA<Container>());
    final Container container = widget as Container;
    expect(container.child, isA<SizedBox>());
    expect((container.child as SizedBox).key, key);
  });
}
