import 'package:flutter/material.dart';

/// Legacy dark constants retained as baseline values while theme-aware widgets
/// consume [AgroThemeTokens.of(context)] cleanly in both Light and Dark modes.
class AgroPalette {
  const AgroPalette._();

  static const Color canvas = Color(0xFF0A0F14);
  static const Color surface = Color(0xFF111821);
  static const Color surfaceRaised = Color(0xFF17212D);
  static const Color terminalBg = Color(0xFF070B0F);
  static const Color border = Color(0xFF233142);

  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldDim = Color(0xFF064E3B);
  static const Color waterBlue = Color(0xFF38BDF8);
  static const Color waterDeep = Color(0xFF0284C7);
  static const Color amber = Color(0xFFF59E0B);
  static const Color amberDim = Color(0xFF451A03);
  static const Color danger = Color(0xFFEF4444);
  static const Color dangerDim = Color(0xFF450A0A);

  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  static const List<String> scriptFallbacks = [
    'Noto Sans',
    'Noto Sans Kannada',
    'Noto Sans Devanagari',
    'Noto Sans Telugu',
    'Roboto',
  ];
}

/// Semantic color tokens automatically resolved for the active Light/Dark theme.
@immutable
class AgroThemeTokens extends ThemeExtension<AgroThemeTokens> {
  const AgroThemeTokens({
    required this.canvas,
    required this.surface,
    required this.surfaceRaised,
    required this.terminalBg,
    required this.border,
    required this.emerald,
    required this.emeraldDim,
    required this.onEmerald,
    required this.waterBlue,
    required this.waterDeep,
    required this.waterBannerBg,
    required this.amber,
    required this.amberDim,
    required this.danger,
    required this.dangerDim,
    required this.purple,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceRaised;
  final Color terminalBg;
  final Color border;
  final Color emerald;
  final Color emeraldDim;
  final Color onEmerald;
  final Color waterBlue;
  final Color waterDeep;
  final Color waterBannerBg;
  final Color amber;
  final Color amberDim;
  final Color danger;
  final Color dangerDim;
  final Color purple;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;

  static const AgroThemeTokens dark = AgroThemeTokens(
    canvas: Color(0xFF0A0F14),
    surface: Color(0xFF111821),
    surfaceRaised: Color(0xFF17212D),
    terminalBg: Color(0xFF070B0F),
    border: Color(0xFF233142),
    emerald: Color(0xFF10B981),
    emeraldDim: Color(0xFF064E3B),
    onEmerald: Color(0xFF022C22),
    waterBlue: Color(0xFF38BDF8),
    waterDeep: Color(0xFF0284C7),
    waterBannerBg: Color(0xFF082F49),
    amber: Color(0xFFF59E0B),
    amberDim: Color(0xFF451A03),
    danger: Color(0xFFEF4444),
    dangerDim: Color(0xFF450A0A),
    purple: Color(0xFFA855F7),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
  );

  /// High-contrast outdoor sunlit farm Light palette.
  static const AgroThemeTokens light = AgroThemeTokens(
    canvas: Color(0xFFF3F7F5),
    surface: Color(0xFFFFFFFF),
    surfaceRaised: Color(0xFFE7EFEA),
    terminalBg: Color(0xFFE2ECE7),
    border: Color(0xFFCBD5E1),
    emerald: Color(0xFF047857),
    emeraldDim: Color(0xFFD1FAE5),
    onEmerald: Colors.white,
    waterBlue: Color(0xFF0369A1),
    waterDeep: Color(0xFF0284C7),
    waterBannerBg: Color(0xFFE0F2FE),
    amber: Color(0xFFB45309),
    amberDim: Color(0xFFFEF3C7),
    danger: Color(0xFFDC2626),
    dangerDim: Color(0xFFFEE2E2),
    purple: Color(0xFF7C3AED),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF334155),
    textMuted: Color(0xFF64748B),
  );

  static AgroThemeTokens of(BuildContext context) {
    final ext = Theme.of(context).extension<AgroThemeTokens>();
    if (ext != null) return ext;
    return Theme.of(context).brightness == Brightness.dark ? dark : light;
  }

  @override
  AgroThemeTokens copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceRaised,
    Color? terminalBg,
    Color? border,
    Color? emerald,
    Color? emeraldDim,
    Color? onEmerald,
    Color? waterBlue,
    Color? waterDeep,
    Color? waterBannerBg,
    Color? amber,
    Color? amberDim,
    Color? danger,
    Color? dangerDim,
    Color? purple,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
  }) {
    return AgroThemeTokens(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      terminalBg: terminalBg ?? this.terminalBg,
      border: border ?? this.border,
      emerald: emerald ?? this.emerald,
      emeraldDim: emeraldDim ?? this.emeraldDim,
      onEmerald: onEmerald ?? this.onEmerald,
      waterBlue: waterBlue ?? this.waterBlue,
      waterDeep: waterDeep ?? this.waterDeep,
      waterBannerBg: waterBannerBg ?? this.waterBannerBg,
      amber: amber ?? this.amber,
      amberDim: amberDim ?? this.amberDim,
      danger: danger ?? this.danger,
      dangerDim: dangerDim ?? this.dangerDim,
      purple: purple ?? this.purple,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  AgroThemeTokens lerp(covariant ThemeExtension<AgroThemeTokens>? other, double t) {
    if (other is! AgroThemeTokens) return this;
    return AgroThemeTokens(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      terminalBg: Color.lerp(terminalBg, other.terminalBg, t)!,
      border: Color.lerp(border, other.border, t)!,
      emerald: Color.lerp(emerald, other.emerald, t)!,
      emeraldDim: Color.lerp(emeraldDim, other.emeraldDim, t)!,
      onEmerald: Color.lerp(onEmerald, other.onEmerald, t)!,
      waterBlue: Color.lerp(waterBlue, other.waterBlue, t)!,
      waterDeep: Color.lerp(waterDeep, other.waterDeep, t)!,
      waterBannerBg: Color.lerp(waterBannerBg, other.waterBannerBg, t)!,
      amber: Color.lerp(amber, other.amber, t)!,
      amberDim: Color.lerp(amberDim, other.amberDim, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerDim: Color.lerp(dangerDim, other.dangerDim, t)!,
      purple: Color.lerp(purple, other.purple, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
    );
  }
}

ThemeData buildAgroDarkTheme() {
  const tokens = AgroThemeTokens.dark;
  const colorScheme = ColorScheme.dark(
    primary: Color(0xFF10B981),
    onPrimary: Color(0xFF022C22),
    secondary: Color(0xFF38BDF8),
    onSecondary: Color(0xFF082F49),
    error: Color(0xFFEF4444),
    onError: Colors.white,
    surface: Color(0xFF111821),
    onSurface: Color(0xFFF1F5F9),
    outline: Color(0xFF233142),
  );
  return _buildThemeFrom(
    brightness: Brightness.dark,
    colorScheme: colorScheme,
    tokens: tokens,
  );
}

ThemeData buildAgroLightTheme() {
  const tokens = AgroThemeTokens.light;
  const colorScheme = ColorScheme.light(
    primary: Color(0xFF047857),
    onPrimary: Colors.white,
    secondary: Color(0xFF0369A1),
    onSecondary: Colors.white,
    error: Color(0xFFDC2626),
    onError: Colors.white,
    surface: Colors.white,
    onSurface: Color(0xFF0F172A),
    outline: Color(0xFFCBD5E1),
  );
  return _buildThemeFrom(
    brightness: Brightness.light,
    colorScheme: colorScheme,
    tokens: tokens,
  );
}

ThemeData _buildThemeFrom({
  required Brightness brightness,
  required ColorScheme colorScheme,
  required AgroThemeTokens tokens,
}) {
  final baseData =
      brightness == Brightness.dark ? ThemeData.dark() : ThemeData.light();
  final baseTextTheme = baseData.textTheme.apply(
    bodyColor: tokens.textPrimary,
    displayColor: tokens.textPrimary,
    fontFamilyFallback: AgroPalette.scriptFallbacks,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: tokens.canvas,
    extensions: [tokens],
    appBarTheme: AppBarTheme(
      backgroundColor: tokens.surface,
      foregroundColor: tokens.textPrimary,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    textTheme: baseTextTheme.copyWith(
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(height: 1.38),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(height: 1.36),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        height: 1.32,
        fontWeight: FontWeight.w700,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        height: 1.25,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: tokens.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: tokens.border, width: 1),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: tokens.border,
      thickness: 1,
      space: 1,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: tokens.emerald,
      inactiveTrackColor: tokens.surfaceRaised,
      thumbColor: tokens.emerald,
      overlayColor: tokens.emerald.withValues(alpha: 0.18),
      valueIndicatorColor: tokens.surfaceRaised,
      valueIndicatorTextStyle: TextStyle(
        color: tokens.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return tokens.textMuted;
        }
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return tokens.textSecondary;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return tokens.surfaceRaised.withValues(alpha: 0.5);
        }
        if (states.contains(WidgetState.selected)) {
          return tokens.emerald;
        }
        return tokens.surfaceRaised;
      }),
      trackOutlineColor: WidgetStateProperty.all(tokens.border),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: tokens.surfaceRaised,
      contentTextStyle: TextStyle(
        color: tokens.textPrimary,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: tokens.border),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: tokens.surface,
      height: 72,
      indicatorColor: tokens.emerald.withValues(alpha: 0.16),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 11.5,
          height: 1.25,
          fontFamilyFallback: AgroPalette.scriptFallbacks,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          color: selected ? tokens.emerald : tokens.textSecondary,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? tokens.emerald : tokens.textSecondary,
          size: 24,
        );
      }),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: tokens.surfaceRaised,
      hintStyle: TextStyle(color: tokens.textMuted),
      labelStyle: TextStyle(color: tokens.textSecondary),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: tokens.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: tokens.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: tokens.emerald, width: 1.5),
      ),
    ),
  );
}
