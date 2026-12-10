// Petaly design tokens and theme. Source of truth: design/DESIGN.md.
// If a value is not in this file, do not invent it in a screen. Ask the designer.
//
// FONTS (decision): no google_fonts dependency is needed. The styles below
// use the family names 'Fraunces' (headings) and 'PlusJakartaSans' (body). The TTF
// files are bundled under `flutter: fonts:` in pubspec.yaml, the platform
// font shows instead (the app still compiles and runs). Bundling the files
// is preferred over google_fonts: it works offline and never contacts a
// font server, which matters for a privacy-first health app.
//
// This file does not import lib/theme.dart. Do not import both files in one
// screen: migrate a screen fully, then drop its old import.

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/material.dart';

import 'package:cycle_app/domain/services/cycle_engine.dart';

// ---------------------------------------------------------------------------
// Colour
// ---------------------------------------------------------------------------

/// One full set of colours. [AppColors] reads from [AppPalette.current],
/// which the app switches with the system light/dark setting (DESIGN.md 48).
class AppPalette {
  const AppPalette({
    required this.shadow,
    required this.cream,
    required this.tile,
    required this.peach,
    required this.blush,
    required this.coral,
    required this.primarySoft,
    required this.wine,
    required this.rose,
    required this.lavender,
    required this.plum,
    required this.plumInk,
    required this.plumMuted,
    required this.plumSoft,
    required this.iris,
    required this.surface,
    required this.hairline,
    required this.outline,
    required this.success,
    required this.error,
    required this.phaseMenstruation,
    required this.phasePredicted,
    required this.phaseFollicular,
    required this.phaseFertile,
    required this.phaseOvulation,
    required this.phaseLuteal,
    required this.onStrongFill,
  });

  /// Card and floating-surface shadow (wine in light, black in dark).
  final Color shadow;
  final Color cream;
  final Color tile;
  final Color peach;
  final Color blush;
  final Color coral;
  final Color primarySoft;
  final Color wine;
  final Color rose;
  final Color lavender;
  final Color plum;
  final Color plumInk;
  final Color plumMuted;
  final Color plumSoft;
  final Color iris;
  final Color surface;
  final Color hairline;
  final Color outline;
  final Color success;
  final Color error;
  final Color phaseMenstruation;
  final Color phasePredicted;
  final Color phaseFollicular;
  final Color phaseFertile;
  final Color phaseOvulation;
  final Color phaseLuteal;
  final Color onStrongFill;

  static const light = AppPalette(
    shadow: Color(0x147A2E52),
    cream: Color(0xFFFFFAFA),
    tile: Color(0xFFF7F0F2),
    peach: Color(0xFFF9DCD8),
    blush: Color(0xFFF5B8B5),
    coral: Color(0xFF7A2E52),
    primarySoft: Color(0xFFF9E4EC),
    wine: Color(0xFF6A2045),
    rose: Color(0xFFE88AA8),
    lavender: Color(0xFFA987B8),
    plum: Color(0xFF2E2530),
    plumInk: Color(0xFF2E2530),
    plumMuted: Color(0xFF7A6B78),
    plumSoft: Color(0xFF5E505C),
    iris: Color(0xFF6E4F80),
    surface: Color(0xFFFFFFFF),
    hairline: Color(0xFFEADCD6),
    outline: Color(0xFFB9A6AE),
    success: Color(0xFF3F6B4E),
    error: Color(0xFFA63A3A),
    phaseMenstruation: Color(0xFFB4485F),
    phasePredicted: Color(0xFFF5B8B5),
    phaseFollicular: Color(0xFFF6C9A0),
    phaseFertile: Color(0xFFD9C6E3),
    phaseOvulation: Color(0xFF6E4F80),
    phaseLuteal: Color(0xFFC9D8C5),
    onStrongFill: Color(0xFFFFFFFF),
  );

  /// Dark palette (DESIGN.md 48.2). Same as light until step 3.
  static const dark = light;

  static AppPalette current = light;

  static bool get isDark => identical(current, dark) && !identical(dark, light);
}

abstract final class AppColors {
  static Color get shadow => AppPalette.current.shadow;

  /// "Petal white": near-white with a breath of rose (v3, DESIGN.md 12).
  // scaffold, launch screen
  static Color get cream => AppPalette.current.cream;

  /// Fill of an unselected answer tile (Flo-like soft blush grey).
  static Color get tile => AppPalette.current.tile;
  // tonal fill, selected nav pill, time chip
  static Color get peach => AppPalette.current.peach;
  // predicted period, wash
  static Color get blush => AppPalette.current.blush;

  /// Berry-rose. Primary action fill (white label, 5.2:1). Never small text.
  /// The name stays "coral" because every screen already uses it.
  // wine (v4, DESIGN.md 13)
  static Color get coral => AppPalette.current.coral;
  static Color get primary => coral;

  /// Selected-tile wash behind a berry border.
  static Color get primarySoft => AppPalette.current.primarySoft;

  /// Titles and big numbers (v4).
  static Color get wine => AppPalette.current.wine;

  /// Pink accent for illustration glows and slider tracks.
  static Color get rose => AppPalette.current.rose;
  // secondary graphics, never text
  static Color get lavender => AppPalette.current.lavender;
  // main text and icons
  static Color get plum => AppPalette.current.plum;
  // text on coral / lavender
  static Color get plumInk => AppPalette.current.plumInk;
  // secondary text on cream or white ONLY
  static Color get plumMuted => AppPalette.current.plumMuted;
  // secondary text on glass / wash
  static Color get plumSoft => AppPalette.current.plumSoft;
  // links, focus, switch on, ovulation
  static Color get iris => AppPalette.current.iris;
  // cards, dialogs
  static Color get surface => AppPalette.current.surface;
  // card borders, dividers (decorative)
  static Color get hairline => AppPalette.current.hairline;
  // input borders, unselected chips
  static Color get outline => AppPalette.current.outline;
  static Color get success => AppPalette.current.success;
  static Color get error => AppPalette.current.error;
  // Rosehip
  static Color get phaseMenstruation => AppPalette.current.phaseMenstruation;
  // Blush
  static Color get phasePredicted => AppPalette.current.phasePredicted;
  // Apricot
  static Color get phaseFollicular => AppPalette.current.phaseFollicular;
  // Lilac
  static Color get phaseFertile => AppPalette.current.phaseFertile;
  // Iris
  static Color get phaseOvulation => AppPalette.current.phaseOvulation;
  // Sage
  static Color get phaseLuteal => AppPalette.current.phaseLuteal;
  // on Rosehip and Iris
  static Color get onStrongFill => AppPalette.current.onStrongFill;
  // on Blush, Apricot, Lilac, Sage
  static Color get onPastelFill => plum;
}

// plumSoft (#5E505C): secondary text for anything that sits on a glass layer
// or directly on the background wash, where plumMuted can fall under 4.5:1.
// Contrast: 4.9:1 on the worst glass case, 5.6:1 on the strongest wash
// colour, 6.8:1 on plain white.

/// Fill + on-fill text colour (+ optional dashed outline) for one phase or
/// calendar day type. Phase names and insight copy live in phase_copy.dart.
class PhaseStyle {
  const PhaseStyle({
    required this.fill,
    required this.onFill,
    this.dashedOutline,
  });

  final Color fill;
  final Color onFill;
  final Color? dashedOutline;
}

abstract final class AppPhase {
  static PhaseStyle get _menstruation => PhaseStyle(
    fill: AppColors.phaseMenstruation,
    onFill: AppColors.onStrongFill,
  );
  static PhaseStyle get _predicted => PhaseStyle(
    fill: AppColors.phasePredicted,
    onFill: AppColors.onPastelFill,
    dashedOutline: AppColors.phaseMenstruation,
  );
  static PhaseStyle get _follicular => PhaseStyle(
    fill: AppColors.phaseFollicular,
    onFill: AppColors.onPastelFill,
  );
  static PhaseStyle get _fertile =>
      PhaseStyle(fill: AppColors.phaseFertile, onFill: AppColors.onPastelFill);
  static PhaseStyle get _ovulation => PhaseStyle(
    fill: AppColors.phaseOvulation,
    onFill: AppColors.onStrongFill,
  );
  static PhaseStyle get _luteal =>
      PhaseStyle(fill: AppColors.phaseLuteal, onFill: AppColors.onPastelFill);

  static PhaseStyle of(Phase p) => switch (p) {
    Phase.menstruation => _menstruation,
    Phase.follicular => _follicular,
    Phase.fertile => _fertile,
    Phase.ovulation => _ovulation,
    Phase.luteal => _luteal,
  };

  /// Calendar day style. Null = no fill (plain day).
  static PhaseStyle? forDay(DayType t) => switch (t) {
    DayType.period => _menstruation,
    DayType.predictedPeriod => _predicted,
    DayType.ovulation => _ovulation,
    DayType.fertile => _fertile,
    DayType.none => null,
  };
}

/// Function forms of [AppPhase] (screens already use these names).
Color phaseFill(Phase p) => AppPhase.of(p).fill;

Color phaseOnFill(Phase p) => AppPhase.of(p).onFill;

/// Short phase name for badges. Same strings as phaseLabel in phase_copy.dart.
String phaseName(Phase p) => switch (p) {
  Phase.menstruation => 'Period',
  Phase.follicular => 'Follicular phase',
  Phase.fertile => 'Fertile window (estimate)',
  Phase.ovulation => 'Ovulation (estimate)',
  Phase.luteal => 'Luteal phase',
};

/// Pastel associated with each cycle phase.
Color washTint(Phase? p) => switch (p) {
  null || Phase.menstruation => AppColors.phasePredicted,
  Phase.follicular => AppColors.phaseFollicular,
  Phase.fertile || Phase.ovulation => AppColors.phaseFertile,
  Phase.luteal => AppColors.phaseLuteal,
};

// ---------------------------------------------------------------------------
// Type
// ---------------------------------------------------------------------------

abstract final class AppFonts {
  // v5 (DESIGN.md 47): titles in Newsreader (opsz 36), big headlines and
  // numbers in Newsreader Display (opsz 72); body in Plus Jakarta Sans.
  static const heading = 'Newsreader';
  static const display = 'NewsreaderDisplay';

  /// v6 (DESIGN.md 48.3): the system font. SF Pro on iPhone (so Dynamic
  /// Type and the native feel work), Roboto on Android.
  static String? get body =>
      defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS
      ? 'CupertinoSystemText'
      : null;

  /// Plus Jakarta Sans, kept only for the onboarding look (DESIGN.md 13).
  static const brand = 'PlusJakartaSans';
}

const _tabular = [FontFeature.tabularFigures()];

abstract final class AppText {
  static TextStyle get display => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 56,
    height: 60 / 56,
    fontWeight: FontWeight.w400,
    letterSpacing: -1.2,
    fontFeatures: _tabular,
    color: AppColors.plum,
  );
  static TextStyle get headline => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.6,
    color: AppColors.wine,
  );
  static TextStyle get title => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.3,
    color: AppColors.wine,
  );

  /// Button labels (DESIGN.md 49.3): Newsreader, like the dates and titles,
  /// so a screen reads in one voice. Even leading keeps it centred in pills.
  static TextStyle get button => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: 19,
    height: 1.2,
    leadingDistribution: TextLeadingDistribution.even,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.plum,
  );

  /// Chip and pill labels (DESIGN.md 49.3), Newsreader like [button].
  static TextStyle get chip => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: 16.5,
    height: 1.2,
    leadingDistribution: TextLeadingDistribution.even,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
    color: AppColors.plum,
  );

  static TextStyle get titleSmall => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: 19,
    height: 24 / 19,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.2,
    color: AppColors.plum,
  );
  static TextStyle get stat => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 34,
    height: 38 / 34,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.6,
    fontFeatures: _tabular,
    color: AppColors.plum,
  );
  static TextStyle get body => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.41,
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w400,
    color: AppColors.plum,
  );
  static TextStyle get bodySmall => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.24,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w400,
    color: AppColors.plumMuted,
  );
  static TextStyle get label => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.41,
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w600,
    color: AppColors.plum,
  );
  static TextStyle get labelSmall => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.24,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w500,
    fontFeatures: _tabular,
    color: AppColors.plum,
  );
  static TextStyle get caption => TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    color: AppColors.plumMuted,
  );
  static TextStyle get calendarDay => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.32,
    fontSize: 16,
    height: 20 / 16,
    fontWeight: FontWeight.w600,
    fontFeatures: _tabular,
    color: AppColors.plum,
  );

  // v2 (DESIGN.md 11)
  /// Onboarding and hero headlines: bigger, tighter, left aligned.
  static TextStyle get hero => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 32,
    height: 38 / 32,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.7,
    color: AppColors.wine,
  );

  /// v3 editorial headline (DESIGN.md 40): Fraunces, for greetings and the
  /// one sentence that matters on a screen.
  static TextStyle get editorial => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.6,
    color: AppColors.wine,
  );

  /// Smaller editorial line (card statements).
  static TextStyle get editorialSmall => TextStyle(
    fontFamily: AppFonts.heading,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.3,
    color: AppColors.wine,
  );

  /// Hint under a hero headline.
  static TextStyle get lead => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.32,
    fontSize: 16,
    height: 21 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.plumSoft,
  );

  /// Small berry field labels, sentence case (no capitals, DESIGN.md 12).
  static TextStyle get eyebrow => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: -0.08,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  /// v5 (DESIGN.md 47): small letter-spaced label above a title or a
  /// list section. Always pass text through toUpperCase().
  static TextStyle get overline => TextStyle(
    fontFamily: AppFonts.body,
    letterSpacing: 0.8,
    fontSize: 12.5,
    height: 16 / 12.5,
    fontWeight: FontWeight.w600,
    color: AppColors.plumMuted,
  );

  /// The value on a picker card.
  static TextStyle get bigNumber => TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 64,
    height: 1,
    fontWeight: FontWeight.w400,
    letterSpacing: -2,
    fontFeatures: _tabular,
    color: AppColors.wine,
  );

  /// Same style, but safe on glass or on the wash (plumSoft, not plumMuted).
  static TextStyle onGlass(TextStyle s) =>
      s.copyWith(color: AppColors.plumSoft);
}

// ---------------------------------------------------------------------------
// Shape
// ---------------------------------------------------------------------------

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
  static const screen = 20.0; // side padding
  static const section = 32.0; // between sections
  static const cardPadding = 20.0; // inside a card
  static const calendarCell = 44.0; // calendar day circle

  // Alias kept because screens already use this name.
  static const card = cardPadding;
}

abstract final class AppRadii {
  static const sheet = 32.0; // sheets (top corners), glass panels
  static const card = 22.0; // top-level cards (v6, DESIGN.md 48.1)
  static const popover = 20.0; // glass popovers (floating, below a sheet)
  static const tile = 16.0; // nested in a card, notification preview
  static const button = 16.0;
  static const input = 14.0;
  static const tag = 8.0;
  static const pill = 999.0; // chips, nav pill, dock, time chip, week cells

  static const sheetBorder = BorderRadius.vertical(top: Radius.circular(sheet));
  static const cardBorder = BorderRadius.all(Radius.circular(card));
  static const popoverBorder = BorderRadius.all(Radius.circular(popover));
  static const tileBorder = BorderRadius.all(Radius.circular(tile));
  static const tagBorder = BorderRadius.all(Radius.circular(tag));
  static const pillBorder = BorderRadius.all(Radius.circular(pill));

  // Aliases kept because screens already use these names. Prefer the
  // *Border names above in new code.
  static const sheetTop = sheetBorder;
  static const cardAll = cardBorder;
  static const popoverAll = popoverBorder;
  static const pillAll = pillBorder;
}

/// Fixed sizes. Layout numbers the coder should not guess.
abstract final class AppDims {
  static const buttonHeight = 56.0;
  static const chipHeight = 40.0;
  static const timeChipHeight = 36.0;
  static const listRowHeight = 56.0;

  // Floating chrome (glass). Content must reserve this much at the bottom.
  static const navHeight = 64.0;
  static const navSideMargin = 20.0;
  static const navBottomMargin = 12.0; // plus the safe-area inset
  static const dockHeight = 52.0; // Today only
  static const dockGap = 8.0;

  // Calendar grid circle. Aliases kept because calendar_screen uses them.
  static const dayCellMaxWidth = AppSpacing.calendarCell;
  static const dayCellHeight = AppSpacing.calendarCell + AppSpacing.sm;

  // Today week strip: tall pill cell (weekday letter over the date number).
  static const weekCellWidth = 44.0;
  static const weekCellHeight = 64.0;
  static const homeDayDisc = 176.0;

  /// Bottom padding for scrollables so nothing hides under floating chrome.
  static double bottomReserve(BuildContext context, {bool dock = false}) =>
      MediaQuery.paddingOf(context).bottom +
      navBottomMargin +
      navHeight +
      AppSpacing.lg +
      (dock ? dockHeight + dockGap : 0);
}

abstract final class AppShadows {
  /// The one shadow. Means "this floats above content". Plum 8%, blur 24, y 8.
  static const float = [
    BoxShadow(color: Color(0x14493D48), blurRadius: 24, offset: Offset(0, 8)),
  ];

  /// Card shadow (DESIGN.md 49): soft pink glow under frosted cards.
  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 24,
      offset: const Offset(0, 10),
    ),
  ];

  /// Frosted card fill and its white rim (DESIGN.md 49), as in the mockups.
  static const frostFill = Color(0xD9FFFFFF);
  static const frostRim = Color(0xE6FFFFFF);
}

abstract final class AppMotion {
  static const crossfade = Duration(milliseconds: 150); // state changes
  static const petalStagger = Duration(milliseconds: 18);
  static const petalGrow = Duration(milliseconds: 240);
  static const petalBloomCap = Duration(milliseconds: 900);
}

// ---------------------------------------------------------------------------
// ThemeData
// ---------------------------------------------------------------------------

ThemeData buildAppTheme() {
  final scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.coral,
    onPrimary: Colors.white,
    primaryContainer: AppColors.peach,
    onPrimaryContainer: AppColors.plum,
    secondary: AppColors.peach,
    onSecondary: AppColors.plum,
    secondaryContainer: AppColors.peach,
    onSecondaryContainer: AppColors.plum,
    tertiary: AppColors.lavender,
    onTertiary: AppColors.plumInk,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.surface,
    onSurface: AppColors.plum,
    onSurfaceVariant: AppColors.plumMuted,
    outline: AppColors.outline,
    outlineVariant: AppColors.hairline,
    surfaceTint: Colors.transparent,
    shadow: AppColors.plum,
  );

  final textTheme = TextTheme(
    displayLarge: AppText.display,
    headlineLarge: AppText.headline,
    headlineMedium: AppText.headline,
    headlineSmall: AppText.headline,
    titleLarge: AppText.title,
    titleMedium: AppText.titleSmall,
    titleSmall: AppText.label,
    bodyLarge: AppText.body,
    bodyMedium: AppText.body,
    bodySmall: AppText.bodySmall,
    labelLarge: AppText.label,
    labelMedium: AppText.labelSmall,
    labelSmall: AppText.caption,
  );

  // v5 (DESIGN.md 47): every button is a flat pill.
  const buttonShape = StadiumBorder();

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.cream,
    textTheme: textTheme,
    fontFamily: AppFonts.body,
    // iOS feel on every platform (DESIGN.md 6b): no ink ripples, pages slide
    // in from the right with swipe-back.
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    pageTransitionsTheme: PageTransitionsTheme(
      builders: {
        for (final p in TargetPlatform.values)
          p: const CupertinoPageTransitionsBuilder(),
      },
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.hairline,
      thickness: 1,
      space: 1,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.cream,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: AppText.title,
      iconTheme: IconThemeData(color: AppColors.plum),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: AppRadii.cardAll),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(AppDims.buttonHeight),
        backgroundColor: AppColors.coral,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.hairline,
        disabledForegroundColor: AppColors.plumSoft,
        textStyle: AppText.label,
        shape: buttonShape,
        elevation: 0,
      ),
    ),
    // Secondary button = tonal peach, no border. Destructive: see
    // [AppButtons.destructive].
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(AppDims.buttonHeight),
        backgroundColor: AppColors.tile,
        foregroundColor: AppColors.plum,
        side: BorderSide.none,
        textStyle: AppText.label,
        shape: buttonShape,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        textStyle: AppText.labelSmall.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surface,
      selectedColor: AppColors.phaseFertile,
      checkmarkColor: AppColors.iris,
      labelStyle: AppText.chip,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      shape: StadiumBorder(side: BorderSide(color: AppColors.outline)),
      side: BorderSide(color: AppColors.outline),
      showCheckmark: true,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.iris
            : AppColors.outline,
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.coral,
      inactiveTrackColor: AppColors.hairline,
      thumbColor: AppColors.coral,
      overlayColor: AppColors.coral.withValues(alpha: .16),
      valueIndicatorColor: AppColors.plum,
      valueIndicatorTextStyle: AppText.caption.copyWith(color: AppColors.cream),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      hintStyle: AppText.bodySmall,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: AppColors.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: AppColors.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
        borderSide: BorderSide(color: AppColors.iris, width: 2),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: Colors.white,
      modalBackgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: AppRadii.sheetTop),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      modalBarrierColor: AppColors.plum.withValues(alpha: .32),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 6,
      shadowColor: AppColors.plum,
      titleTextStyle: AppText.title,
      contentTextStyle: AppText.body,
      shape: RoundedRectangleBorder(borderRadius: AppRadii.cardAll),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.plum,
      contentTextStyle: AppText.body.copyWith(color: AppColors.cream),
      actionTextColor: AppColors.phaseFertile,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.input),
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: AppColors.plum,
      textColor: AppColors.plum,
      minTileHeight: AppDims.listRowHeight,
      contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.card),
    ),
  );
}

/// Button styles that the theme cannot express as a default.
abstract final class AppButtonStyles {
  static final destructive = AppButtons.destructive;
}

abstract final class AppButtons {
  /// Destructive: error label on white, 1.5px error border. Settings and
  /// confirm dialogs only.
  static final destructive = OutlinedButton.styleFrom(
    minimumSize: const Size.fromHeight(AppDims.buttonHeight),
    backgroundColor: AppColors.surface,
    foregroundColor: AppColors.error,
    side: BorderSide(color: AppColors.error, width: 1.5),
    textStyle: AppText.label,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(AppRadii.button)),
    ),
  );
}
