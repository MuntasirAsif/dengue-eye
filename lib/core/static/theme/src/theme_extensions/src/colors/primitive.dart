part of 'colors.dart';

/// Primitive color palette — mockup-based dengue app dark theme
class _Primitive {
  // Backgrounds
  static const Color bgMain = Color(0xFF05090D);
  static const Color bgShell = Color(0xFF141414);
  static const Color bgPanelSoft = Color(0xFF1E1E1E);

  // Borders
  static const Color borderSoft = Color(0x14FFFFFF);
  static const Color borderPanel = Color(0x1FFFFFFF);
  static const Color borderStrong = Color(0x2EFFFFFF);

  // Text
  static const Color textMain = Color(0xFFF4F7FB);
  static const Color textMuted = Color(0xFF9AA7B5);
  static const Color textSoft = Color(0xFF6F7D8C);
  static const Color textDisabled = Color(0xFF46515E);

  // Accent
  static const Color accent = Color(0xFF34B27B);
  static const Color accentSoft = Color(0x1F34B27B);
  static const Color accentBorder = Color(0x4734B27B);

  // Status
  static const Color statusRed = Color(0xFFD66B5F);
  static const Color statusRedSoft = Color(0x24D66B5F);
  static const Color statusAmber = Color(0xFFCAA76A);
  static const Color statusAmberSoft = Color(0x24CAA76A);
  static const Color statusBlue = Color(0xFF6F9FB8);
  static const Color statusBlueSoft = Color(0x246F9FB8);
  static const Color statusGreen = Color(0xFF6BA67E);
  static const Color statusGreenSoft = Color(0x246BA67E);

  // Risk
  static const Color critical = Color(0xFFEF4444);
  static const Color high = Color(0xFFFB923C);
  static const Color moderate = Color(0xFFFACC15);
  static const Color low = Color(0xFF22C55E);
  static const Color info = Color(0xFF22D3EE);
  static const Color userLocation = Color(0xFF0EA5E9);

  // Legacy aliases for backward compat
  static const Color brand = accent;
  static const Color scaffoldColor = bgMain;
  static const Color brandLight = Color(0xFFEEA572);
  static const Color textFieldFillColor = bgPanelSoft;
  static const Color textFieldBorderColor = borderPanel;
  static const Color textFieldFocusBorderColor = accent;
  static const Color success = statusGreen;
  static const Color error = statusRed;
  static const Color warning = statusAmber;
  static const Color neutral0 = textMain;
  static const Color neutral10 = Color(0xFFF5F5F5);
  static const Color neutral20 = Color(0xFFE0E0E0);
  static const Color neutral30 = Color(0xFF9E9E9E);
  static const Color neutral40 = Color(0xFF757575);
  static const Color neutral50 = Color(0xFF424242);
  static const Color neutral60 = Color(0xFF1E1E1E);
  static const Color accentBlue = statusBlue;
  static const Color accentPurple = Color(0xFF9B59B6);
  static const Color accentYellow = Color(0xFFF1C40F);
}
