/// DurationFormatter provides utility functions for formatting workout durations
/// Converts minutes into human-readable time formats
/// Makes the app display times consistently throughout the UI
class DurationFormatter {
  // ============================================
  // TODO: FORMAT DURATION IN MINUTES
  // Convert minutes to "X hours Y minutes" format
  // ============================================

  /// TODO: Create static String formatMinutes(int minutes) method
  /// This method should:
  /// 1. Calculate hours by dividing minutes by 60 (use ~/ for integer division)
  /// 2. Calculate remaining minutes using modulo operator (%)
  /// 3. Build a string based on the values:
  ///    - If 0 minutes: return '0 min'
  ///    - If less than 60 minutes: return 'X min'
  ///    - If exact hours (no remaining minutes): return 'X hr' or 'X hrs'
  ///    - If hours and minutes: return 'X hr Y min' or 'X hrs Y min'
  ///
  /// Examples:
  ///   formatMinutes(0) → '0 min'
  ///   formatMinutes(45) → '45 min'
  ///   formatMinutes(60) → '1 hr'
  ///   formatMinutes(90) → '1 hr 30 min'
  ///   formatMinutes(150) → '2 hrs 30 min'
  ///
  /// Tips:
  /// - Use if-else conditions to handle different cases
  /// - Use plural 'hrs' when hours > 1, singular 'hr' when hours == 1
  /// - Use string interpolation: '$hours hr $minutes min'

  // ============================================
  // TODO: FORMAT TO SHORT DURATION
  // Convert minutes to compact format "XXm" or "Xh XXm"
  // ============================================

  /// TODO: Create static String formatShort(int minutes) method
  /// This method creates a compact representation for tight spaces
  /// Examples:
  ///   formatShort(45) → '45m'
  ///   formatShort(60) → '1h'
  ///   formatShort(90) → '1h 30m'
  ///   formatShort(150) → '2h 30m'
  ///
  /// Implementation:
  /// 1. Calculate hours and remaining minutes (same as formatMinutes)
  /// 2. Build compact string:
  ///    - If less than 60 minutes: return '${minutes}m'
  ///    - If exact hours: return '${hours}h'
  ///    - If hours and minutes: return '${hours}h ${minutes}m'

  // ============================================
  // TODO: FORMAT TO HOURS AS DECIMAL
  // Convert minutes to decimal hours for calculations
  // ============================================

  /// TODO: Create static String formatAsHours(int minutes) method
  /// Converts minutes to decimal hours with 1 decimal place
  /// Useful for displaying total workout time in reports
  ///
  /// Examples:
  ///   formatAsHours(60) → '1.0 hrs'
  ///   formatAsHours(90) → '1.5 hrs'
  ///   formatAsHours(45) → '0.8 hrs'
  ///   formatAsHours(150) → '2.5 hrs'
  ///
  /// Implementation:
  /// 1. Divide minutes by 60.0 to get decimal hours (use double division)
  /// 2. Format to 1 decimal place using .toStringAsFixed(1)
  /// 3. Add ' hrs' suffix
  /// 4. Handle singular/plural (optional): '1.0 hr' vs 'X.X hrs'

  // ============================================
  // TODO: PARSE DURATION STRING
  // Convert formatted string back to minutes (reverse operation)
  // ============================================

  /// TODO: Create static int parseToMinutes(String durationStr) method
  /// This is useful for parsing user input or stored formatted strings
  ///
  /// Should handle:
  ///   '45 min' → 45
  ///   '1 hr' → 60
  ///   '1 hr 30 min' → 90
  ///   '2 hrs 30 min' → 150
  ///
  /// Implementation approach:
  /// 1. Use String methods like contains(), split(), replaceAll()
  /// 2. Extract hours and minutes using regex or string parsing
  /// 3. Convert to integers and calculate total minutes
  /// 4. Return total minutes
  ///
  /// Hint: You can use regular expressions:
  ///   - RegExp(r'(\d+)\s*hr') to find hours
  ///   - RegExp(r'(\d+)\s*min') to find minutes
  ///   - Use firstMatch() to extract the number
  ///
  /// Or simple string parsing:
  ///   - Check if contains 'hr' and 'min'
  ///   - Split by spaces and extract numbers
  ///   - Handle edge cases (missing hr or min)

  // ============================================
  // TODO: BONUS - FORMAT WITH SECONDS
  // For more precise duration display (optional)
  // ============================================

  /// TODO: OPTIONAL - Create static String formatWithSeconds(int totalSeconds) method
  /// Converts seconds to "Xh Ym Zs" format
  /// Useful if your app tracks workout duration in seconds
  ///
  /// Examples:
  ///   formatWithSeconds(3665) → '1h 1m 5s'
  ///   formatWithSeconds(90) → '1m 30s'
  ///   formatWithSeconds(45) → '45s'
  ///
  /// Implementation:
  /// 1. Calculate hours: totalSeconds ~/ 3600
  /// 2. Calculate minutes: (totalSeconds % 3600) ~/ 60
  /// 3. Calculate seconds: totalSeconds % 60
  /// 4. Build string based on which values are non-zero
}
