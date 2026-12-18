import 'package:flutter/material.dart';

/// Application color palette defined from the ScamShield design specification.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Exact Design Palette Hex Colors
  // ---------------------------------------------------------------------------

  // Row 1
  static const Color royalBlue = Color(0xFF1F4DB9);
  static const Color neutralGray = Color(0xFF8E8E93);
  static const Color coolGray = Color(0xFF9CA3AF);
  static const Color lightSkyBlue = Color(0xFFA9D6FF);
  static const Color brightBlue = Color(0xFF0088FF);
  static const Color softBlue = Color(0xFFA8D4F5);
  static const Color darkNavyBlue = Color(0xFF0B3D91);
  static const Color indigoBlue = Color(0xFF4059FA);
  static const Color darkSlate = Color(0xFF40495A);
  static const Color borderGray = Color(0xFFD9D9D9);

  // Row 2
  static const Color black = Color(0xFF000000);
  static const Color slateGray = Color(0xFF475569);
  static const Color offWhite = Color(0xFFF8F9FA);
  static const Color successGreen = Color(0xFF34A853);
  static const Color infoBlue = Color(0xFF4285F4);
  static const Color dangerRed = Color(0xFFEB4335);
  static const Color warningAmber = Color(0xFFFBBC05);
  static const Color vibrantBlue = Color(0xFF0E52F2);
  static const Color mediumGray = Color(0xFF757575);
  static const Color periwinkleBlue = Color(0xFF88AFEE);

  // Row 3
  static const Color paleBlueGray = Color(0xFFD0DDE7);
  static const Color softGreen = Color(0xFF8ED581);
  static const Color darkGreen = Color(0xFF299345);

  // Typography / Base Neutrals
  static const Color white = Color(0xFFFFFFFF);

  // ---------------------------------------------------------------------------
  // Semantic Aliases (for consistent UI usage across screens)
  // ---------------------------------------------------------------------------
  static const Color primary = royalBlue;
  static const Color primaryDark = darkNavyBlue;
  static const Color primaryAccent = vibrantBlue;
  static const Color primaryLight = lightSkyBlue;

  static const Color background = offWhite;
  static const Color surface = white;
  static const Color surfaceMuted = paleBlueGray;

  static const Color textPrimary = black;
  static const Color textSecondary = slateGray;
  static const Color textMuted = mediumGray;
  static const Color textHint = coolGray;
  static const Color textOnPrimary = white;

  static const Color divider = borderGray;
  static const Color success = successGreen;
  static const Color successDark = darkGreen;
  static const Color successLight = softGreen;
  static const Color warning = warningAmber;
  static const Color error = dangerRed;
  static const Color info = infoBlue;

  // Splash Screen Gradient
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      darkNavyBlue,
      royalBlue,
      vibrantBlue,
    ],
  );
}
