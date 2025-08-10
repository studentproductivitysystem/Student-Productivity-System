import 'package:flutter/material.dart';

/// A centralized design system for the SPMS application
/// This file contains the color palette, typography, and spacing guidelines
class SPMSTheme {
  // Primary color palette
  static const Color primaryColor = Color(0xFF5B64CF); // Main app color
  static const Color primaryLightColor = Color(0xFF8B92E5); // Lighter version
  static const Color primaryDarkColor = Color(0xFF3A43A9); // Darker version
  static const Color primaryBackground = Color(0xFFF8F9FF); // App background
  
  // Neutrals
  static const Color surfaceColor = Colors.white;
  static const Color onSurfaceColor = Color(0xFF1D1D35); // Near-black text
  static const Color subtleText = Color(0xFF6E6E87); // Subdued text
  static const Color dividerColor = Color(0xFFE5E6F0);
  
  // Section accent colors - coordinated to work well with primary palette
  static const Color homeAccent = Color(0xFF5B64CF); // Home - Same as primary
  static const Color subjectsAccent = Color(0xFF56AEFF); // Subjects - Blue
  static const Color membersAccent = Color(0xFFE469FF); // Members - Purple
  static const Color todaysWorkAccent = Color(0xFFFF9566); // Today's Work - Orange
  static const Color projectsAccent = Color(0xFF69D3BC); // Projects - Teal
  static const Color settingsAccent = Color(0xFF8A8A96); // Settings - Gray
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB547);
  static const Color error = Color(0xFFFF5252);
  static const Color info = Color(0xFF2196F3);
  
  // Spacing units (for consistent padding/margins)
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  
  // Card styling
  static BoxDecoration cardDecoration = BoxDecoration(
    color: surfaceColor,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
  
  // Applied accent with card decoration
  static BoxDecoration accentCardDecoration(Color accentColor) {
    return BoxDecoration(
      color: surfaceColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: dividerColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: accentColor.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
  
  // Text styles
  static const TextStyle headingLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: onSurfaceColor,
    height: 1.2,
  );
  
  static const TextStyle headingMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: onSurfaceColor,
    height: 1.2,
  );
  
  static const TextStyle headingSmall = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: onSurfaceColor,
    height: 1.2,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: onSurfaceColor,
    height: 1.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: onSurfaceColor,
    height: 1.5,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: subtleText,
    height: 1.5,
  );
  
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: onSurfaceColor,
    letterSpacing: 0.5,
  );
  
  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: subtleText,
    letterSpacing: 0.5,
  );
  
  // Button styles
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );
  
  static ButtonStyle outlinedButtonStyle = OutlinedButton.styleFrom(
    foregroundColor: primaryColor,
    side: const BorderSide(color: primaryColor),
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );
  
  // Input decoration
  static InputDecoration inputDecoration = InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: dividerColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: dividerColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: primaryColor),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
    fillColor: surfaceColor,
    filled: true,
  );
  
  // Get theme data for the app
  static ThemeData getThemeData() {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: primaryBackground,
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        secondary: primaryLightColor,
        background: primaryBackground,
        surface: surfaceColor,
        error: error,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceColor,
        elevation: 0,
        foregroundColor: onSurfaceColor,
        centerTitle: true,
      ),
      cardTheme: CardTheme(
        color: surfaceColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      textTheme: TextTheme(
  displayLarge: headingLarge,
  displayMedium: headingMedium,
  titleLarge: headingSmall,
  bodyLarge: bodyLarge,
  bodyMedium: bodyMedium,
  bodySmall: bodySmall,
  labelLarge: labelLarge,
  labelMedium: labelMedium,
  // Removed deprecated `subtitle1` (replaced by `bodyMedium` above)
),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: primaryButtonStyle,
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: outlinedButtonStyle,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputDecoration.border,
        enabledBorder: inputDecoration.enabledBorder,
        focusedBorder: inputDecoration.focusedBorder,
        contentPadding: inputDecoration.contentPadding,
        filled: inputDecoration.filled ?? false,
        fillColor: inputDecoration.fillColor,
      ),
      dividerTheme: const DividerThemeData(
        color: dividerColor,
        thickness: 1,
        space: 1,
      ),
    );
  }
}