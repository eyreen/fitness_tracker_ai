/// AppConstants class contains all constant values used throughout the fitness tracker app
/// This centralizes configuration, making it easy to update values in one place
/// Using constants prevents typos and makes the code more maintainable
class AppConstants {
  // ============================================
  // TODO: APP INFORMATION
  // Define basic app metadata
  // ============================================

  /// TODO: Define application name
  /// Example: static const String appName = 'FitTrack AI';

  /// TODO: Define current version of the application
  /// Example: static const String appVersion = '1.0.0';

  // ============================================
  // TODO: SUPABASE CONFIGURATION
  // Supabase is the backend database and authentication service
  // Configure your Supabase project credentials here
  // ============================================

  /// TODO: Define Supabase project URL
  /// Get this from your Supabase dashboard at https://app.supabase.com
  /// Replace 'YOUR_SUPABASE_URL' with your actual project URL
  /// Example: 'https://xxxxx.supabase.co'
  /// Hint: static const String supabaseUrl = 'YOUR_SUPABASE_URL';

  /// TODO: Define Supabase anonymous key
  /// This is the public key for client-side access (safe to expose)
  /// Get this from your Supabase project settings under API section
  /// Example: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...'
  /// Hint: static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // ============================================
  // TODO: OPENAI API CONFIGURATION
  // For AI-powered features like workout recommendations and meal analysis
  // ============================================

  /// TODO: Define OpenAI API key for authentication
  /// Get this from https://platform.openai.com/api-keys
  /// IMPORTANT: In production apps, store this securely on a backend server
  /// For learning purposes, it's OK to put it here
  /// Hint: static const String openAiApiKey = 'YOUR_OPENAI_API_KEY';

  /// TODO: Define OpenAI model to use for AI requests
  /// Recommended: 'gpt-4o-mini' - cost-effective and fast
  /// Alternatives: 'gpt-4', 'gpt-3.5-turbo', 'gpt-4-turbo'
  /// Hint: static const String openAiModel = 'gpt-4o-mini';

  // ============================================
  // TODO: API ENDPOINTS
  // URLs for external services
  // ============================================

  /// TODO: Define OpenAI API endpoint for chat completions
  /// This is the URL we send AI requests to
  /// Hint: static const String openAiApiUrl = 'https://api.openai.com/v1/chat/completions';

  /// TODO: OPTIONAL - Define OpenAI Vision API endpoint for image analysis
  /// Used for analyzing food photos
  /// Hint: This uses the same chat completions endpoint with image input

  // ============================================
  // TODO: EXERCISE CATEGORIES
  // Predefined categories for organizing workouts
  // These help users categorize and filter their exercise activities
  // ============================================

  /// TODO: Create a List<String> of exercise categories
  /// Include at least 8-10 different types of exercises
  /// Example categories:
  ///   - 'Cardio' (running, cycling, swimming)
  ///   - 'Strength' (weightlifting, resistance training)
  ///   - 'Yoga' (flexibility, mindfulness)
  ///   - 'Sports' (basketball, soccer, tennis)
  ///   - 'HIIT' (high intensity interval training)
  ///   - 'Pilates' (core strength, flexibility)
  ///   - 'Walking' (low intensity cardio)
  ///   - 'Cycling' (indoor/outdoor biking)
  ///   - 'Swimming' (pool workouts)
  ///   - 'Other' (miscellaneous activities)
  /// Hint: static const List<String> exerciseCategories = [...];

  // ============================================
  // TODO: MEAL TYPES
  // Categories for organizing daily meals
  // ============================================

  /// TODO: Create a List<String> of meal types
  /// Include standard meal times throughout the day
  /// Example meal types:
  ///   - 'Breakfast' (morning meal)
  ///   - 'Lunch' (midday meal)
  ///   - 'Dinner' (evening meal)
  ///   - 'Snack' (between meal snacks)
  ///   - 'Pre-Workout' (fuel before exercise)
  ///   - 'Post-Workout' (recovery nutrition)
  /// Hint: static const List<String> mealTypes = [...];

  // ============================================
  // TODO: INTENSITY LEVELS
  // Workout intensity classifications
  // ============================================

  /// TODO: Create a List<String> of intensity levels
  /// These help users track how hard they're working
  /// Example levels:
  ///   - 'Low' (light activity, easy breathing)
  ///   - 'Medium' (moderate effort, can still talk)
  ///   - 'High' (vigorous activity, difficult to talk)
  /// Hint: static const List<String> intensityLevels = [...];

  // ============================================
  // TODO: DATE FORMATS
  // Standardized date formatting throughout the app
  // Uses intl package formatting patterns
  // ============================================

  /// TODO: Define full date format
  /// Example: "Jan 15, 2024"
  /// Hint: static const String dateFormat = 'MMM dd, yyyy';

  /// TODO: Define month and year format
  /// Example: "January 2024"
  /// Hint: static const String monthYearFormat = 'MMMM yyyy';

  /// TODO: Define short date format
  /// Example: "15/01/24"
  /// Hint: static const String shortDateFormat = 'dd/MM/yy';

  /// TODO: Define time format
  /// Example: "2:30 PM"
  /// Hint: static const String timeFormat = 'h:mm a';

  // ============================================
  // TODO: PAGINATION
  // Controls how many items load at once
  // Affects performance and user experience
  // ============================================

  /// TODO: Define number of workouts to load per page
  /// Lower numbers = faster loading, more frequent pagination
  /// Higher numbers = fewer page loads, more initial load time
  /// Recommended: 20-30 items
  /// Hint: static const int workoutsPerPage = 20;

  /// TODO: Define number of meals to load per page
  /// Similar consideration as workouts
  /// Hint: static const int mealsPerPage = 20;

  // ============================================
  // TODO: IMAGE PROCESSING
  // Settings for image compression and quality when uploading food photos
  // ============================================

  /// TODO: Define maximum width for processed images (in pixels)
  /// Images larger than this will be resized to save storage/bandwidth
  /// Recommended: 1920 for high quality, 1280 for balanced
  /// Hint: static const int maxImageWidth = 1920;

  /// TODO: Define maximum height for processed images (in pixels)
  /// Recommended: 1080 for high quality, 720 for balanced
  /// Hint: static const int maxImageHeight = 1080;

  /// TODO: Define image quality for compression (0-100)
  /// Higher = better quality but larger file size
  /// Recommended: 85 for good balance
  /// Hint: static const int imageQuality = 85;

  // ============================================
  // TODO: FITNESS GOALS
  // Default calorie and macro targets
  // ============================================

  /// TODO: Define default daily calorie goal
  /// This is a starting point, users can customize
  /// Recommended: 2000-2500 calories
  /// Hint: static const int defaultCalorieGoal = 2000;

  /// TODO: Define default protein goal in grams
  /// Recommended: 50-150g depending on activity level
  /// Hint: static const int defaultProteinGoal = 100;

  /// TODO: Define default carbs goal in grams
  /// Hint: static const int defaultCarbsGoal = 250;

  /// TODO: Define default fats goal in grams
  /// Hint: static const int defaultFatsGoal = 70;

  // ============================================
  // TODO: AI CHAT SUGGESTED QUESTIONS
  // Pre-written questions users can tap to ask the AI fitness assistant
  // ============================================

  /// TODO: Create a List<String> of suggested fitness questions
  /// These appear as quick-action buttons in the chat interface
  /// Make them helpful and relevant to fitness tracking
  /// Example questions:
  ///   - 'How many calories did I burn this week?'
  ///   - 'What workouts did I do most often?'
  ///   - 'Suggest a workout plan for today'
  ///   - 'Analyze my nutrition this week'
  ///   - 'How can I improve my fitness routine?'
  ///   - 'Am I meeting my protein goals?'
  /// Hint: static const List<String> aiSuggestedQuestions = [...];
}

/// TODO: Create ExerciseIcons class to map exercise categories to emoji icons
/// This provides visual representation for each exercise type
/// Example structure:
/// class ExerciseIcons {
///   static const Map<String, String> icons = {
///     'Cardio': '🏃',
///     'Strength': '💪',
///     'Yoga': '🧘',
///     'Sports': '⚽',
///     // ... add icons for all exercise categories
///   };
/// }

/// TODO: Create MealIcons class to map meal types to emoji icons
/// Example structure:
/// class MealIcons {
///   static const Map<String, String> icons = {
///     'Breakfast': '🍳',
///     'Lunch': '🥗',
///     'Dinner': '🍽️',
///     // ... add icons for all meal types
///   };
/// }

/// TODO: Create SupabaseTables class with database table names
/// Using constants prevents typos when querying the database
/// Example structure:
/// class SupabaseTables {
///   /// Table storing all workout records
///   static const String workouts = 'workouts';
///
///   /// Table storing all meal records
///   static const String meals = 'meals';
///
///   /// Table storing user account information
///   static const String users = 'users';
///
///   /// Table storing food images
///   static const String foodImages = 'food_images';
/// }
