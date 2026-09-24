import 'dart:ui';
import 'package:flutter/material.dart';

enum FoldDisplayMode {
  /// Samsung Galaxy Z Fold Cover Screen (~6.3", ~23.1:9 narrow aspect ratio, width < 600dp)
  cover,

  /// Samsung Galaxy Z Fold Inner Main Screen (~7.6", ~21.6:18, width 600dp - 900dp)
  inner,

  /// Factory Floor Landscape Mode (High contrast, low cognitive load, touch-first drum view)
  landscapeFloor,

  /// Samsung DeX Desktop Mode or large external monitor (width >= 900dp)
  dex,
}

class FoldDeviceMetrics {
  final double width;
  final double height;
  final double aspectRatio;
  final Orientation orientation;
  final List<DisplayFeature> displayFeatures;
  final FoldDisplayMode displayMode;

  const FoldDeviceMetrics({
    required this.width,
    required this.height,
    required this.aspectRatio,
    required this.orientation,
    required this.displayFeatures,
    required this.displayMode,
  });

  bool get isCover => displayMode == FoldDisplayMode.cover;
  bool get isInner => displayMode == FoldDisplayMode.inner;
  bool get isLandscapeFloor => displayMode == FoldDisplayMode.landscapeFloor;
  bool get isDeX => displayMode == FoldDisplayMode.dex;
  bool get isDualPaneCapable => isInner || isDeX || isLandscapeFloor;

  factory FoldDeviceMetrics.fromMediaQuery(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final size = mediaQuery.size;
    final width = size.width;
    final height = size.height;
    final aspectRatio = width / (height == 0 ? 1 : height);
    final orientation = mediaQuery.orientation;
    final displayFeatures = mediaQuery.displayFeatures;

    FoldDisplayMode mode;

    if (width >= 960) {
      mode = FoldDisplayMode.dex;
    } else if (width >= 600 && orientation == Orientation.landscape) {
      mode = FoldDisplayMode.landscapeFloor;
    } else if (width >= 600) {
      mode = FoldDisplayMode.inner;
    } else {
      mode = FoldDisplayMode.cover;
    }

    return FoldDeviceMetrics(
      width: width,
      height: height,
      aspectRatio: aspectRatio,
      orientation: orientation,
      displayFeatures: displayFeatures,
      displayMode: mode,
    );
  }
}

class FoldResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, FoldDeviceMetrics metrics) builder;

  const FoldResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final metrics = FoldDeviceMetrics.fromMediaQuery(context);
    return builder(context, metrics);
  }
}
