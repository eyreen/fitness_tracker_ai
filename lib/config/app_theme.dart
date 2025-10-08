// TODO: Import necessary Flutter packages
// TODO: Import 'package:flutter/material.dart' for Material Design widgets and theme
// TODO: Import 'package:google_fonts/google_fonts.dart' for custom fonts

/// TODO: Create AppTheme class to centralize all app styling
/// This class will define colors, text styles, and widget themes for the entire app
/// Using a centralized theme makes the app consistent and easy to customize
class AppTheme {
  // ============================================
  // TODO: DEFINE COLOR CONSTANTS
  // Create static const Color variables for the app's color palette
  // ============================================

  /// TODO: Define primaryColor - the main brand color for the fitness app
  /// Suggestion: Use an energetic color like green, blue, or orange
  /// Example: static const Color primaryColor = Color(0xFF00C853);

  /// TODO: Define secondaryColor - complementary color for accents
  /// Should work well with primaryColor

  /// TODO: Define accentColor - for highlights and important elements

  /// TODO: Define successColor - for positive actions (goals achieved)
  /// Suggestion: Green shade like Color(0xFF00E676)

  /// TODO: Define warningColor - for warnings or moderate intensity
  /// Suggestion: Orange/amber color

  /// TODO: Define errorColor - for errors and high intensity workouts
  /// Suggestion: Red shade

  /// TODO: Define backgroundColor - main app background color
  /// Suggestion: Light color for light theme like Color(0xFFF5F7FA)

  /// TODO: Define cardColor - color for card widgets
  /// Typically white (Colors.white) for light theme

  /// TODO: Define textPrimaryColor - main text color
  /// Dark color for readability, like Color(0xFF2C3E50)

  /// TODO: Define textSecondaryColor - secondary/muted text color
  /// Lighter than primary for less important text

  // ============================================
  // TODO: CREATE LIGHT THEME
  // Build a complete ThemeData object for light mode
  // ============================================

  /// TODO: Create static ThemeData lightTheme variable
  /// TODO: Set useMaterial3: true to use latest Material Design
  /// TODO: Set brightness: Brightness.light
  /// TODO: Set primaryColor to your defined primaryColor
  /// TODO: Set scaffoldBackgroundColor to backgroundColor
  ///
  /// TODO: Create ColorScheme.light() with:
  ///   - primary: primaryColor
  ///   - secondary: secondaryColor
  ///   - tertiary: accentColor
  ///   - surface: cardColor
  ///   - background: backgroundColor
  ///   - error: errorColor
  ///
  /// TODO: Create TextTheme using GoogleFonts for consistent typography
  /// Define these text styles (use Poppins for headings, Inter for body):
  ///   - displayLarge: 32px, bold, for page titles
  ///   - displayMedium: 28px, bold, for section titles
  ///   - displaySmall: 24px, semi-bold (w600)
  ///   - headlineMedium: 20px, semi-bold
  ///   - headlineSmall: 18px, semi-bold
  ///   - titleLarge: 16px, semi-bold
  ///   - bodyLarge: 16px, normal weight
  ///   - bodyMedium: 14px, normal weight
  ///   - bodySmall: 12px, normal weight, secondary color
  ///   - labelLarge: 14px, semi-bold
  ///
  /// TODO: Create CardTheme with:
  ///   - elevation: 0 (flat design)
  ///   - shape: RoundedRectangleBorder with 16px border radius
  ///   - color: cardColor
  ///   - shadowColor: slight shadow for depth
  ///
  /// TODO: Create ElevatedButtonThemeData with:
  ///   - backgroundColor: primaryColor
  ///   - foregroundColor: white
  ///   - elevation: 0
  ///   - padding: horizontal 24, vertical 16
  ///   - shape: rounded corners (12px radius)
  ///   - textStyle: 16px, semi-bold
  ///
  /// TODO: Create InputDecorationTheme with:
  ///   - filled: true
  ///   - fillColor: white
  ///   - border: rounded outline (12px radius)
  ///   - enabledBorder: grey border
  ///   - focusedBorder: primary color border (2px width)
  ///   - errorBorder: error color border
  ///   - contentPadding: 16px horizontal and vertical
  ///
  /// TODO: Create FloatingActionButtonThemeData with:
  ///   - backgroundColor: primaryColor
  ///   - foregroundColor: white
  ///   - elevation: 4
  ///
  /// TODO: Create AppBarTheme with:
  ///   - elevation: 0 (flat)
  ///   - backgroundColor: backgroundColor
  ///   - foregroundColor: textPrimaryColor
  ///   - centerTitle: true
  ///   - titleTextStyle: Poppins, 20px, semi-bold
  ///
  /// TODO: Create BottomNavigationBarThemeData with:
  ///   - backgroundColor: white
  ///   - selectedItemColor: primaryColor
  ///   - unselectedItemColor: textSecondaryColor
  ///   - elevation: 8
  ///   - type: BottomNavigationBarType.fixed

  // ============================================
  // TODO: CREATE DARK THEME
  // Build a complete ThemeData object for dark mode
  // ============================================

  /// TODO: Create static ThemeData darkTheme variable
  /// TODO: Set useMaterial3: true
  /// TODO: Set brightness: Brightness.dark
  /// TODO: Set primaryColor to your defined primaryColor (same as light)
  /// TODO: Set scaffoldBackgroundColor to dark color like Color(0xFF1A1D2E)
  ///
  /// TODO: Create ColorScheme.dark() with:
  ///   - primary: primaryColor
  ///   - secondary: secondaryColor
  ///   - tertiary: accentColor
  ///   - surface: Color(0xFF242938) - slightly lighter than background
  ///   - background: Color(0xFF1A1D2E) - dark background
  ///   - error: errorColor
  ///
  /// TODO: Create TextTheme for dark mode (same structure as light theme)
  ///   Use white and Colors.white70 for text colors instead of dark colors
  ///   Example: displayLarge should use Colors.white instead of textPrimaryColor
  ///   Example: bodyLarge should use Colors.white70 for better readability
  ///
  /// TODO: Create CardTheme for dark mode:
  ///   - Same structure as light theme
  ///   - color: Color(0xFF242938) instead of white
  ///
  /// TODO: Optionally add other dark theme customizations for:
  ///   - elevatedButtonTheme (if different from light)
  ///   - inputDecorationTheme (with dark background colors)
  ///   - appBarTheme (with dark background)
  ///   - bottomNavigationBarTheme (with dark background)
}
