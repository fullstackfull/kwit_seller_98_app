import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syriacosmeticsmanger/theme/aura_identity.dart';
import 'package:syriacosmeticsmanger/theme/aura_light.dart';

/// The colours of the garden at night, and of the same garden by day.
///
/// The five colours of the house never change ([forest], [ivory], [sand], [sage], [rose]); each light
/// says which of its tones stands where. What is written in [text], [secondText], [mutedText],
/// [primary], [success], [warning] or [error] is readable on [background], [surface] and [surfaceAlt]
/// of the same light; `test/signature_glass_look_test.dart` measures it.
@immutable
class AuraPalette {
  const AuraPalette._({
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.surfaceAlt,
    required this.surfaceOver,
    required this.text,
    required this.secondText,
    required this.mutedText,
    required this.border,
    required this.strongBorder,
    required this.fill,
    required this.strongFill,
    required this.leaf,
    required this.leafSoft,
    required this.success,
    required this.successMark,
    required this.successLow,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorMark,
    required this.errorSoft,
    required this.accentBright,
    required this.before,
    required this.rest,
    required this.badge,
    required this.onBadge,
    required this.heat,
    required this.series,
  });

  static const Color forest = Color(0xFF8E22CC);
  static const Color ivory = Color(0xFFF4F8FE);
  static const Color sand = Color(0xFFC465EA);
  static const Color sage = Color(0xFFD2CCE7);
  static const Color rose = Color(0xFF26A9F2);

  static const AuraPalette light = AuraPalette._(
    primary: forest,
    onPrimary: ivory,
    accent: Color(0xFFB34EDB),
    background: Color(0xFFECEAFA),
    surface: Color(0xFFF3F9FD),
    surfaceAlt: Color(0xFFE7E2FD),
    surfaceOver: Color(0xFFF5F7FF),
    text: Color(0xFF10204F),
    secondText: Color(0xFF443C79),
    mutedText: Color(0xFF644B84),
    border: Color(0x1C132662),
    strongBorder: Color(0x38132662),
    fill: Color(0x0E132662),
    strongFill: Color(0x1A132662),
    leaf: Color(0xFF983DD2),
    leafSoft: Color(0xFFE2D3F9),
    success: Color(0xFF0B634E),
    successMark: Color(0xFF117961),
    successLow: Color(0xFF7AD2BC),
    successSoft: Color(0xFFD9F2EB),
    warning: Color(0xFF764506),
    warningSoft: Color(0xFFFBEBC9),
    error: Color(0xFF921A3F),
    errorMark: Color(0xFFBB315A),
    errorSoft: Color(0xFFFCE1E9),
    accentBright: Color(0xFF9C39C0),
    before: Color(0xFFB86ACC),
    rest: Color(0xFF917CA7),
    badge: Color(0xFF902DB7),
    onBadge: Color(0xFFFFFFFF),
    heat: <Color>[
      Color(0x0D132662),
      Color(0xFFE7E2FB),
      Color(0xFFD3BAEE),
      Color(0xFFBF81E7),
      Color(0xFF9847D1),
      Color(0xFF3F2AA0),
    ],
    series: <Color>[
      Color(0xFF8E22CC),
      Color(0xFF2488E5),
      Color(0xFFD9559B),
      Color(0xFFB5830F),
      Color(0xFF16927A),
      Color(0xFFC4532F),
    ],
  );

  static const AuraPalette dark = AuraPalette._(
    primary: ivory,
    onPrimary: Color(0xFF14224D),
    accent: Color(0xFFE2B4F6),
    background: Color(0xFF0A0E26),
    surface: Color(0xFF132046),
    surfaceAlt: Color(0xFF2F2F75),
    surfaceOver: Color(0xFF15234D),
    text: ivory,
    secondText: Color(0xFFD8D1E7),
    mutedText: Color(0xFFB9A8CC),
    border: Color(0x1FDFD3F1),
    strongBorder: Color(0x3DDFD3F1),
    fill: Color(0x12E4D5FA),
    strongFill: Color(0x24E4D5FA),
    leaf: Color(0xFFD499FD),
    leafSoft: Color(0xFF312D84),
    success: Color(0xFF04E0BC),
    successMark: Color(0xFF1BC7A5),
    successLow: Color(0xFF0B6A53),
    successSoft: Color(0xFF134134),
    warning: Color(0xFFF5CF8B),
    warningSoft: Color(0xFF223767),
    error: Color(0xFFF7ACC1),
    errorMark: Color(0xFFF49DB5),
    errorSoft: Color(0xFF5B1029),
    accentBright: Color(0xFFF6E9FD),
    before: Color(0xFFAB6CBC),
    rest: Color(0xFF8F70AA),
    badge: Color(0xFFE2B4F6),
    onBadge: Color(0xFF14224D),
    heat: <Color>[
      Color(0x0EE4D5FA),
      Color(0xFF332E86),
      Color(0xFF742FBA),
      Color(0xFFAC60DA),
      Color(0xFFD7A7FF),
      Color(0xFFE9E2FD),
    ],
    series: <Color>[
      Color(0xFFA252DC),
      Color(0xFF479DFE),
      Color(0xFFC370AB),
      Color(0xFFBE902F),
      Color(0xFF3BAE9E),
      Color(0xFFCB6E57),
    ],
  );

  static AuraPalette of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraPalette inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;

  /// The words that are read best on [fill], itself laid over [surface]: [text] or [onPrimary].
  Color wordsOn(Color fill) {
    final double behind =
        Color.alphaBlend(fill, surface).computeLuminance() + .05;
    double contrast(Color words) {
      final double light = words.computeLuminance() + .05;
      return light > behind ? light / behind : behind / light;
    }

    return contrast(text) >= contrast(onPrimary) ? text : onPrimary;
  }

  /// What is filled or written in the brand's strongest colour: its own by day, ivory by night.
  final Color primary;

  /// Words and icons on [primary], [success], [warning] and [error].
  final Color onPrimary;

  /// The sand lamp as a mark: a line, a dot, an icon. For words in sand there is [warning].
  final Color accent;

  /// [accent] where it shines most: the first stop of a road, the edge of what is chosen.
  final Color accentBright;

  final Color background;
  final Color surface;

  /// A part inside a [surface]: a picture that is still loading, a track, a chip.
  final Color surfaceAlt;

  /// What floats over the page: a sheet, a menu, a question.
  final Color surfaceOver;

  final Color text;

  /// Words that belong to a figure and stand beside it.
  final Color secondText;

  /// Words nobody has to read first.
  final Color mutedText;

  final Color border;
  final Color strongBorder;

  /// A breath of colour on whatever lies behind: the ground of a segment, of a round button.
  final Color fill;
  final Color strongFill;

  /// The living colour of the shop, in which its niches are lit and its own figures are drawn. It says nothing: what went well is
  /// [success].
  final Color leaf;

  /// Behind what the shop itself says: its side of a talk, its answer to a review.
  final Color leafSoft;

  final Color success;
  final Color successMark;

  /// Where a green bar runs out to.
  final Color successLow;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorMark;
  final Color errorSoft;

  /// The same measure in the period before, and everything that is neither chosen nor before.
  final Color before;
  final Color rest;

  final Color badge;
  final Color onBadge;

  /// Six steps of light, from an hour without an order to the fullest one.
  final List<Color> heat;

  /// The colours of several lines in one chart, always in this order.
  final List<Color> series;
}

/// The corners of the look.
abstract final class AuraShape {
  /// The pane that leads a page, and a sheet.
  static const double stage = 28;
  static const double card = 24;
  static const double inner = 16;

  /// A photograph.
  static const double photo = 16;
  static const double input = 16;
  static const double glass = 28;
  static const double button = 999;

  /// The least height of anything that is touched.
  static const double touch = 48;

  /// A pane through which nothing shines, for a decoration that cannot be a `AuraPaneWidget`.
  static BoxDecoration paper(BuildContext context, {double corner = card}) =>
      BoxDecoration(
          gradient: AuraLight.of(context).paperGradient,
          borderRadius: BorderRadius.circular(corner),
          border: Border.all(color: AuraPalette.of(context).border));

  /// A bar at the foot or the head of a page: paper from edge to edge, with one hairline to the page.
  static BoxDecoration bar(BuildContext context, {bool isAtFoot = true}) {
    final AuraPalette palette = AuraPalette.of(context);
    final BorderSide line = BorderSide(color: palette.border);
    return BoxDecoration(
        color: palette.surface,
        border: isAtFoot ? Border(top: line) : Border(bottom: line));
  }

  /// The line around a field.
  static OutlineInputBorder field(Color color, [double width = 1]) =>
      OutlineInputBorder(
          borderRadius: BorderRadius.circular(input),
          borderSide: BorderSide(color: color, width: width));
}

/// The letters of the shop: one family for a page in Arabic, one for a page in English, and thin
/// [figures] for a number that stands alone, in both.
///
/// The shared text styles are read without a context, so the language is told here by the app itself
/// before it builds a page.
abstract final class AuraType {
  static const String arabic = AuraIdentity.arabicLetters;
  static const String latin = AuraIdentity.latinLetters;

  /// The letters of an English page again, as one file that draws every weight between 200 and 700 and
  /// gives every digit the same width. It has digits, signs and Latin letters only.
  static const String figures = 'AuraFigures';

  /// The letters of an English page have no Arabic ones; a name written in Arabic inside it takes them
  /// from the family of an Arabic page.
  static const List<String> fallback = <String>[arabic];

  static String _languageCode = 'ar';

  static String get languageCode => _languageCode;

  static String get family => _languageCode == 'ar' ? arabic : latin;

  /// Dates are written in the same digits as prices and counts, in every language.
  static void readIn(String languageCode) {
    _languageCode = languageCode;
    DateFormat.useNativeDigitsByDefaultFor('ar', false);
  }

  /// A number that stands alone. The larger it is the thinner and the closer it is set.
  static TextStyle figure(double size, {double? weight, Color? color}) {
    final double drawn =
        weight ?? (size >= 44 ? 250 : (size >= 24 ? 300 : 400));

    return TextStyle(
      fontFamily: figures,
      fontFamilyFallback: const <String>[latin, arabic],
      fontSize: size,
      height: 1.05,
      color: color,
      letterSpacing: size >= 24 ? -size * .035 : 0,
      fontWeight: FontWeight.values[(drawn / 100).round().clamp(1, 9) - 1],
      fontVariations: <FontVariation>[FontVariation.weight(drawn)],
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
  }

  /// A price that no longer counts. In the letters of the figures, since the line through a word is as
  /// thin as a hair in the Arabic ones and nobody sees it.
  static TextStyle struck(double size, Color color) =>
      figure(size, weight: 500, color: color).copyWith(
          height: 1.4,
          decoration: TextDecoration.lineThrough,
          decorationColor: color);

  /// Words in the letters of the language being read, never set apart or drawn together.
  static TextStyle words(double size, FontWeight weight, [Color? color]) =>
      TextStyle(
        fontFamily: family,
        fontFamilyFallback: fallback,
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: 0,
      );

  /// The name of a page.
  static TextStyle get pageTitle => words(27, FontWeight.w800);

  /// The name of a part of a page, and of a sheet.
  static TextStyle get title => words(17, FontWeight.w800);

  /// The name of a figure, a row, a button.
  static TextStyle get label => words(14, FontWeight.w700);

  /// What is said about it. Nothing that is read is written smaller.
  static TextStyle get note => words(14, FontWeight.w500);

  /// The smallest words there are, for a name under a mark.
  static TextStyle get small => words(13, FontWeight.w700);

  /// The name of a field on the edge of it. Flutter draws it at three quarters, so this is [small] once it is there.
  static TextStyle get nameOnTheEdge => words(17.4, FontWeight.w600);

  /// A number on the axis of a chart, the smallest there is.
  static TextStyle get axis => figure(12, weight: 500);
}
