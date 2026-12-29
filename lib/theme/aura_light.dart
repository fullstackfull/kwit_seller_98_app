import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The light of the garden: what is a gradient, a glow or an edge and never a word.
///
/// [AuraPalette] holds the plain colours. The two lights hold the same parts, so that a widget asks
/// for the part and never for the hour.
@immutable
class AuraLight {
  const AuraLight._({
    required this.ground,
    required this.fieldAbove,
    required this.fieldBelow,
    required this.pane,
    required this.paper,
    required this.paneShadow,
    required this.paneLamp,
    required this.edgeLamp,
    required this.edgeAbove,
    required this.edgeBelow,
    required this.stage,
    required this.stageAbove,
    required this.stageBelow,
    required this.flash,
    required this.lamp,
    required this.onLamp,
    required this.lampEdge,
    required this.lampShadow,
    required this.sheet,
    required this.glass,
    required this.glassEdge,
    required this.veil,
    required this.bar,
    required this.chosenBar,
    required this.liquid,
    required this.goal,
  });

  static const AuraLight night = AuraLight._(
    ground: <Color>[Color(0xFF0B1026), Color(0xFF0B0F26), Color(0xFF0E1634)],
    fieldAbove: Color(0x1CE3B5F6),
    fieldBelow: Color(0x38AE64E0),
    pane: <Color>[Color(0x5C5F36A2), Color(0x75132760), Color(0x8F111D42)],
    paper: <Color>[Color(0xFF16244D), Color(0xFF101B3C), Color(0xFF0E1735)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DECC4FE),
    edgeLamp: Color(0xB3F5DDFF),
    edgeAbove: Color(0x2BE3D6FA),
    edgeBelow: Color(0x0DE3D6FA),
    stage: <Color>[Color(0x5C5F36A2), Color(0x75132760), Color(0x8F111D42)],
    stageAbove: Color(0x0FECC4FE),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BF2D6FE),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80F8EAFC),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73E3B5F6),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF393088), Color(0xFF272C6D)],
    glass: Color(0x9E102660),
    glassEdge: Color(0x33E6E2FC),
    veil: Color(0x9E040615),
    bar: <Color>[Color(0xFFD499FD), Color(0xFF8E22CB)],
    chosenBar: <Color>[Color(0xFFF7E8FD), Color(0xFFE2B3F6), Color(0xFFC465EA)],
    liquid: <Color>[Color(0xFFE9E2FD), Color(0xFFD499FD), Color(0xFF642FAF)],
    goal: <Color>[Color(0xFF9138CA), Color(0xFFD499FD)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFF4F8FD), Color(0xFFEAE2FC), Color(0xFFE9E2FC)],
    fieldAbove: Color(0xB3F5E0FE),
    fieldBelow: Color(0xB8D3BDEF),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1F5F9FE), Color(0xC7F4F7FD)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFF4F7FF), Color(0xFFF5F8FD)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x403E2AA0),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D3E2A9F), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33F6EAFE),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A3E2A9F),
    stage: <Color>[Color(0xFF262B6F), Color(0xFF12214D), Color(0xFF0F1B40)],
    stageAbove: Color(0x1FECC4FE),
    stageBelow: Color(0x57AE64E0),
    flash: Color(0x57ECBDFE),
    lamp: <Color>[Color(0xFF9128D3), Color(0xFF5829B2), Color(0xFF8E22CC)],
    onLamp: Color(0xFFF4F8FE),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x998E22CC),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFF3F9FD)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x61122561),
    bar: <Color>[Color(0xFFAB64D7), Color(0xFFD8B9F4)],
    chosenBar: <Color>[Color(0xFFB046DA), Color(0xFFD16BFA), Color(0xFFDD92FC)],
    liquid: <Color>[Color(0xFFA758DB), Color(0xFF983DD2), Color(0xFF4C2CA2)],
    goal: <Color>[Color(0xFF6A2AB7), Color(0xFFAB64D7)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFF7E8FD),
    Color(0xFFE2B3F6),
    Color(0xFFC465EA),
  ];
  static const Color onSandLamp = Color(0xFF14224D);

  static AuraLight of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraLight inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? night : day;

  final List<Color> ground;
  final Color fieldAbove;
  final Color fieldBelow;

  final List<Color> pane;

  /// [pane] where nothing may shine through: under a row that is pushed aside, behind a bar.
  final List<Color> paper;
  final List<BoxShadow> paneShadow;

  /// The light of the lamp in the ceiling on the face of a pane and on its upper edge.
  final Color paneLamp;
  final Color edgeLamp;
  final Color edgeAbove;
  final Color edgeBelow;

  /// The pane that leads a page: a piece of the night, by day as well.
  final List<Color> stage;
  final Color stageAbove;
  final Color stageBelow;

  /// What crosses a pane whose figures have changed.
  final Color flash;

  /// The main button and what is chosen.
  final List<Color> lamp;
  final Color onLamp;
  final Color lampEdge;
  final List<BoxShadow> lampShadow;

  final List<Color> sheet;
  final Color glass;
  final Color glassEdge;
  final Color veil;

  final List<Color> bar;
  final List<Color> chosenBar;

  /// The three depths of a liquid in a bottle, from its surface down.
  final List<Color> liquid;
  final List<Color> goal;

  LinearGradient get lampGradient => lampOf(lamp);

  LinearGradient get paneGradient => _downwards(pane);

  LinearGradient get paperGradient => _downwards(paper);

  static LinearGradient _downwards(List<Color> colors) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .44, 1],
      colors: colors);

  LinearGradient get sheetGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .22],
      colors: sheet);

  LinearGradient get barGradient => LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bar);

  LinearGradient get chosenBarGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .46, 1],
      colors: chosenBar);

  /// Lamplight falls from the upper left in every language: it is a lamp in the room, not a word.
  static LinearGradient lampOf(List<Color> colors) => LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const <double>[0, .46, 1],
      transform: const _Slanting(),
      colors: colors);
}

/// Lays a gradient that runs from left to right at a slope of sixty degrees and lets it reach both
/// corners exactly, whatever the box: on a disc as on a button as wide as the page.
class _Slanting extends GradientTransform {
  const _Slanting();

  static const double _slope = math.pi / 3;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final double reach =
        (bounds.width * math.cos(_slope) + bounds.height * math.sin(_slope)) /
            math.max(bounds.width, 1e-3);
    final Offset middle = bounds.center;

    return Matrix4.translationValues(middle.dx, middle.dy, 0)
      ..rotateZ(_slope)
      ..scaleByDouble(reach, reach, 1, 1)
      ..translateByDouble(-middle.dx, -middle.dy, 0, 1);
  }
}
