// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $LibGen {
  const $LibGen();

  /// Directory path: lib/core
  $LibCoreGen get core => const $LibCoreGen();
}

class $AssetsEmojisGen {
  const $AssetsEmojisGen();

  /// File path: assets/emojis/anxious.svg
  SvgGenImage get anxious => const SvgGenImage('assets/emojis/anxious.svg');

  /// File path: assets/emojis/calm.svg
  SvgGenImage get calm => const SvgGenImage('assets/emojis/calm.svg');

  /// File path: assets/emojis/hopeful.svg
  SvgGenImage get hopeful => const SvgGenImage('assets/emojis/hopeful.svg');

  /// File path: assets/emojis/joyful.svg
  SvgGenImage get joyful => const SvgGenImage('assets/emojis/joyful.svg');

  /// File path: assets/emojis/neutral.svg
  SvgGenImage get neutral => const SvgGenImage('assets/emojis/neutral.svg');

  /// File path: assets/emojis/sad.svg
  SvgGenImage get sad => const SvgGenImage('assets/emojis/sad.svg');

  /// File path: assets/emojis/stressed.svg
  SvgGenImage get stressed => const SvgGenImage('assets/emojis/stressed.svg');

  /// File path: assets/emojis/tired.svg
  SvgGenImage get tired => const SvgGenImage('assets/emojis/tired.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    anxious,
    calm,
    hopeful,
    joyful,
    neutral,
    sad,
    stressed,
    tired,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/book.svg
  SvgGenImage get book => const SvgGenImage('assets/icons/book.svg');

  /// File path: assets/icons/crown.svg
  SvgGenImage get crown => const SvgGenImage('assets/icons/crown.svg');

  /// File path: assets/icons/heart-outline.svg
  SvgGenImage get heartOutline =>
      const SvgGenImage('assets/icons/heart-outline.svg');

  /// File path: assets/icons/home.svg
  SvgGenImage get home => const SvgGenImage('assets/icons/home.svg');

  /// File path: assets/icons/mental.svg
  SvgGenImage get mental => const SvgGenImage('assets/icons/mental.svg');

  /// File path: assets/icons/notification.svg
  SvgGenImage get notification =>
      const SvgGenImage('assets/icons/notification.svg');

  /// File path: assets/icons/physical.svg
  SvgGenImage get physical => const SvgGenImage('assets/icons/physical.svg');

  /// File path: assets/icons/quick_quiz.svg
  SvgGenImage get quickQuiz => const SvgGenImage('assets/icons/quick_quiz.svg');

  /// File path: assets/icons/spiritual.svg
  SvgGenImage get spiritual => const SvgGenImage('assets/icons/spiritual.svg');

  /// File path: assets/icons/study_material.svg
  SvgGenImage get studyMaterial =>
      const SvgGenImage('assets/icons/study_material.svg');

  /// File path: assets/icons/task.svg
  SvgGenImage get task => const SvgGenImage('assets/icons/task.svg');

  /// File path: assets/icons/user.svg
  SvgGenImage get user => const SvgGenImage('assets/icons/user.svg');

  /// File path: assets/icons/user_group.svg
  SvgGenImage get userGroup => const SvgGenImage('assets/icons/user_group.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    book,
    crown,
    heartOutline,
    home,
    mental,
    notification,
    physical,
    quickQuiz,
    spiritual,
    studyMaterial,
    task,
    user,
    userGroup,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/OB1.png
  AssetGenImage get ob1 => const AssetGenImage('assets/images/OB1.png');

  /// File path: assets/images/OB2.png
  AssetGenImage get ob2 => const AssetGenImage('assets/images/OB2.png');

  /// File path: assets/images/OB3.png
  AssetGenImage get ob3 => const AssetGenImage('assets/images/OB3.png');

  /// File path: assets/images/app_icon.png
  AssetGenImage get appIcon =>
      const AssetGenImage('assets/images/app_icon.png');

  /// File path: assets/images/google.png
  AssetGenImage get google => const AssetGenImage('assets/images/google.png');

  /// List of all assets
  List<AssetGenImage> get values => [ob1, ob2, ob3, appIcon, google];
}

class $LibCoreGen {
  const $LibCoreGen();

  /// Directory path: lib/core/gen
  $LibCoreGenGen get gen => const $LibCoreGenGen();
}

class $LibCoreGenGen {
  const $LibCoreGenGen();
}

class Assets {
  const Assets._();

  static const $AssetsEmojisGen emojis = $AssetsEmojisGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $LibGen lib = $LibGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
