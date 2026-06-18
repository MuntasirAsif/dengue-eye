part of '../colors.dart';

class LightColorExtension extends ThemeExtension<LightColorExtension>
    implements ColorExtension {
  const LightColorExtension({
    this.border = _Primitive.neutral20,
    this.icon = _Primitive.neutral40,
    this.onPrimary = _Primitive.neutral0,
    this.primary = _Primitive.brand,
    this.scaffoldBackground = _Primitive.scaffoldColor,
    this.success = _Primitive.success,
    this.error = _Primitive.error,
    this.warning = _Primitive.warning,
    this.info = _Primitive.info,
    this.disabled = _Primitive.neutral20,
    this.active = _Primitive.brand,
    this.inactive = _Primitive.neutral30,
    this.appBar = const _LightAppBarColors(),
    this.bottomNavBar = const _LightBottomNavBarColors(),
    this.pageView = const _LightPageViewColors(),
    this.text = const _LightTextColors(),
    this.secondary = _Primitive.brandLight,
    this.textFieldFillColor = _Primitive.textFieldFillColor,
    this.textFieldBorderColor = _Primitive.textFieldBorderColor,
    this.textFieldFocusBorderColor = _Primitive.textFieldFocusBorderColor,
    this.accent = const _LightAccentColors(),
    this.statusRed = _Primitive.statusRed,
    this.statusAmber = _Primitive.statusAmber,
    this.statusBlue = _Primitive.statusBlue,
    this.statusGreen = _Primitive.statusGreen,
    this.critical = _Primitive.critical,
    this.high = _Primitive.high,
    this.moderate = _Primitive.moderate,
    this.low = _Primitive.low,
    this.userLocation = _Primitive.userLocation,
    this.bgShell = _Primitive.bgShell,
    this.bgPanelSoft = _Primitive.bgPanelSoft,
    this.borderSoft = _Primitive.borderSoft,
    this.borderStrong = _Primitive.borderStrong,
    this.accentSoft = _Primitive.accentSoft,
    this.accentBorder = _Primitive.accentBorder,
    this.statusRedSoft = _Primitive.statusRedSoft,
    this.statusAmberSoft = _Primitive.statusAmberSoft,
    this.statusBlueSoft = _Primitive.statusBlueSoft,
    this.statusGreenSoft = _Primitive.statusGreenSoft,
  });

  @override final Color border;
  @override final Color icon;
  @override final Color onPrimary;
  @override final Color primary;
  @override final Color secondary;
  @override final Color scaffoldBackground;
  @override final AppBarColors appBar;
  @override final BottomNavBarColors bottomNavBar;
  @override final PageViewColors pageView;
  @override final TextColors text;
  @override final AccentColors accent;
  @override final Color success;
  @override final Color error;
  @override final Color textFieldFillColor;
  @override final Color textFieldBorderColor;
  @override final Color warning;
  @override final Color info;
  @override final Color disabled;
  @override final Color active;
  @override final Color inactive;
  @override final Color textFieldFocusBorderColor;
  @override final Color statusRed;
  @override final Color statusAmber;
  @override final Color statusBlue;
  @override final Color statusGreen;
  @override final Color critical;
  @override final Color high;
  @override final Color moderate;
  @override final Color low;
  @override final Color userLocation;
  @override final Color bgShell;
  @override final Color bgPanelSoft;
  @override final Color borderSoft;
  @override final Color borderStrong;
  @override final Color accentSoft;
  @override final Color accentBorder;
  @override final Color statusRedSoft;
  @override final Color statusAmberSoft;
  @override final Color statusBlueSoft;
  @override final Color statusGreenSoft;

  @override
  LightColorExtension copyWith({
    Color? border, Color? icon, Color? onPrimary, Color? primary,
    Color? scaffoldBackground, Color? success, Color? error,
    Color? warning, Color? info, Color? disabled, Color? active,
    Color? inactive, AppBarColors? appBar, BottomNavBarColors? bottomNavBar,
    PageViewColors? pageView, TextColors? text, AccentColors? accent,
    Color? textFieldFillColor, Color? textFieldBorderColor,
    Color? textFieldFocusBorderColor,
    Color? statusRed, Color? statusAmber, Color? statusBlue, Color? statusGreen,
    Color? critical, Color? high, Color? moderate, Color? low,
    Color? userLocation,
    Color? bgShell, Color? bgPanelSoft, Color? borderSoft, Color? borderStrong,
    Color? accentSoft, Color? accentBorder,
    Color? statusRedSoft, Color? statusAmberSoft,
    Color? statusBlueSoft, Color? statusGreenSoft,
  }) {
    return LightColorExtension(
      border: border ?? this.border,
      icon: icon ?? this.icon,
      onPrimary: onPrimary ?? this.onPrimary,
      primary: primary ?? this.primary,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      disabled: disabled ?? this.disabled,
      active: active ?? this.active,
      inactive: inactive ?? this.inactive,
      appBar: appBar ?? this.appBar,
      bottomNavBar: bottomNavBar ?? this.bottomNavBar,
      pageView: pageView ?? this.pageView,
      text: text ?? this.text,
      accent: accent ?? this.accent,
      textFieldFillColor: textFieldFillColor ?? this.textFieldFillColor,
      textFieldBorderColor: textFieldBorderColor ?? this.textFieldBorderColor,
      textFieldFocusBorderColor: textFieldFocusBorderColor ?? this.textFieldFocusBorderColor,
      statusRed: statusRed ?? this.statusRed,
      statusAmber: statusAmber ?? this.statusAmber,
      statusBlue: statusBlue ?? this.statusBlue,
      statusGreen: statusGreen ?? this.statusGreen,
      critical: critical ?? this.critical,
      high: high ?? this.high,
      moderate: moderate ?? this.moderate,
      low: low ?? this.low,
      userLocation: userLocation ?? this.userLocation,
      bgShell: bgShell ?? this.bgShell,
      bgPanelSoft: bgPanelSoft ?? this.bgPanelSoft,
      borderSoft: borderSoft ?? this.borderSoft,
      borderStrong: borderStrong ?? this.borderStrong,
      accentSoft: accentSoft ?? this.accentSoft,
      accentBorder: accentBorder ?? this.accentBorder,
      statusRedSoft: statusRedSoft ?? this.statusRedSoft,
      statusAmberSoft: statusAmberSoft ?? this.statusAmberSoft,
      statusBlueSoft: statusBlueSoft ?? this.statusBlueSoft,
      statusGreenSoft: statusGreenSoft ?? this.statusGreenSoft,
    );
  }

  @override
  ThemeExtension<LightColorExtension> lerp(
    covariant ThemeExtension<LightColorExtension>? other, double t,
  ) {
    if (other is! LightColorExtension) return this;
    return LightColorExtension(
      border: Color.lerp(border, other.border, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      active: Color.lerp(active, other.active, t)!,
      inactive: Color.lerp(inactive, other.inactive, t)!,
      appBar: t < 0.5 ? appBar : other.appBar,
      bottomNavBar: t < 0.5 ? bottomNavBar : other.bottomNavBar,
      pageView: t < 0.5 ? pageView : other.pageView,
      text: t < 0.5 ? text : other.text,
      accent: t < 0.5 ? accent : other.accent,
      textFieldFillColor: Color.lerp(textFieldFillColor, other.textFieldFillColor, t)!,
      textFieldBorderColor: Color.lerp(textFieldBorderColor, other.textFieldBorderColor, t)!,
      textFieldFocusBorderColor: Color.lerp(textFieldFocusBorderColor, other.textFieldFocusBorderColor, t)!,
      statusRed: Color.lerp(statusRed, other.statusRed, t)!,
      statusAmber: Color.lerp(statusAmber, other.statusAmber, t)!,
      statusBlue: Color.lerp(statusBlue, other.statusBlue, t)!,
      statusGreen: Color.lerp(statusGreen, other.statusGreen, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      high: Color.lerp(high, other.high, t)!,
      moderate: Color.lerp(moderate, other.moderate, t)!,
      low: Color.lerp(low, other.low, t)!,
      userLocation: Color.lerp(userLocation, other.userLocation, t)!,
      bgShell: Color.lerp(bgShell, other.bgShell, t)!,
      bgPanelSoft: Color.lerp(bgPanelSoft, other.bgPanelSoft, t)!,
      borderSoft: Color.lerp(borderSoft, other.borderSoft, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      accentBorder: Color.lerp(accentBorder, other.accentBorder, t)!,
      statusRedSoft: Color.lerp(statusRedSoft, other.statusRedSoft, t)!,
      statusAmberSoft: Color.lerp(statusAmberSoft, other.statusAmberSoft, t)!,
      statusBlueSoft: Color.lerp(statusBlueSoft, other.statusBlueSoft, t)!,
      statusGreenSoft: Color.lerp(statusGreenSoft, other.statusGreenSoft, t)!,
    );
  }
}
