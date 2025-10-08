// TODO: Import UUID package for generating unique IDs
// TODO: Import 'package:uuid/uuid.dart'

/// TODO: Create enum MealType
/// Enums provide type-safe constants for meal categories
/// This ensures only valid meal types can be used
///
/// Define meal types matching your AppConstants.mealTypes:
///   - breakfast (morning meal)
///   - lunch (midday meal)
///   - dinner (evening meal)
///   - snack (between-meal snacks)
///   - preWorkout (fuel before exercise)
///   - postWorkout (recovery nutrition)
///
/// Example:
/// enum MealType {
///   breakfast,
///   lunch,
///   dinner,
///   snack,
///   preWorkout,
///   postWorkout
/// }
///
/// Alternative: Use camelCase names
/// enum MealType {
///   breakfast,
///   lunch,
///   dinner,
///   snack,
///   preWorkout,  // Represents "Pre-Workout"
///   postWorkout  // Represents "Post-Workout"
/// }

/// MealModel represents a food/meal entry in the app
/// This is a data model (pure data, no UI logic)
/// It stores information about meals including calories and macronutrients
class MealModel {
  // ============================================
  // TODO: DEFINE FIELDS - All meal properties
  // Using 'final' makes these fields immutable (can't change after creation)
  // ============================================

  /// TODO: Define unique identifier for this meal
  /// Type: String
  /// Hint: final String id;

  /// TODO: Define ID of the user who owns this meal
  /// Type: String
  /// Hint: final String userId;

  /// TODO: Define meal title/name
  /// Type: String
  /// Example: "Grilled Chicken Salad", "Protein Shake", "Oatmeal with Berries"
  /// Hint: final String title;

  /// TODO: Define meal type/category
  /// Type: MealType (the enum you created above)
  /// Example: MealType.breakfast
  /// Hint: final MealType mealType;

  /// TODO: Define total calories in the meal
  /// Type: double
  /// Example: 450.5
  /// Hint: final double calories;

  /// TODO: Define protein content in grams
  /// Type: double
  /// Example: 35.0 (35 grams of protein)
  /// Hint: final double protein;

  /// TODO: Define carbohydrate content in grams
  /// Type: double
  /// Example: 45.5
  /// Hint: final double carbs;

  /// TODO: Define fat content in grams
  /// Type: double
  /// Example: 12.0
  /// Hint: final double fats;

  /// TODO: Define date when the meal was consumed
  /// Type: DateTime
  /// Hint: final DateTime date;

  /// TODO: Define optional notes about the meal
  /// Type: String? (nullable)
  /// Example: "Homemade, organic ingredients"
  /// Hint: final String? notes;

  /// TODO: Define optional image ID linking to food photo
  /// Type: String? (nullable)
  /// This would reference an image stored in Supabase storage
  /// Hint: final String? imageId;

  /// TODO: Define whether this meal was analyzed by AI
  /// Type: bool
  /// Default: false
  /// True if AI analyzed a food photo to get nutrition info
  /// Hint: final bool isAiGenerated;

  /// TODO: Define when this meal record was created
  /// Type: DateTime
  /// Hint: final DateTime createdAt;

  /// TODO: Define when this meal record was last updated
  /// Type: DateTime
  /// Hint: final DateTime updatedAt;

  // ============================================
  // TODO: DEFAULT CONSTRUCTOR
  // ============================================

  /// TODO: Create constructor MealModel({...})
  /// Mark all fields as required except:
  ///   - notes (optional, nullable)
  ///   - imageId (optional, nullable)
  ///   - isAiGenerated (provide default value: false)
  ///
  /// Example structure:
  /// MealModel({
  ///   required this.id,
  ///   required this.userId,
  ///   required this.title,
  ///   required this.mealType,
  ///   required this.calories,
  ///   required this.protein,
  ///   required this.carbs,
  ///   required this.fats,
  ///   required this.date,
  ///   this.notes,
  ///   this.imageId,
  ///   this.isAiGenerated = false,
  ///   required this.createdAt,
  ///   required this.updatedAt,
  /// });

  // ============================================
  // TODO: FACTORY CONSTRUCTOR - Create new meal
  // ============================================

  /// TODO: Create factory constructor MealModel.create({...})
  /// Automatically generates ID and timestamps
  ///
  /// Parameters (all except id, createdAt, updatedAt):
  ///   - required String userId
  ///   - required String title
  ///   - required MealType mealType
  ///   - required double calories
  ///   - required double protein
  ///   - required double carbs
  ///   - required double fats
  ///   - required DateTime date
  ///   - String? notes
  ///   - String? imageId
  ///   - bool isAiGenerated = false
  ///
  /// Implementation:
  /// 1. Get current time: final now = DateTime.now();
  /// 2. Generate UUID: final id = const Uuid().v4();
  /// 3. Return new MealModel with all fields
  ///
  /// Example usage:
  /// final meal = MealModel.create(
  ///   userId: 'user123',
  ///   title: 'Chicken Salad',
  ///   mealType: MealType.lunch,
  ///   calories: 350.0,
  ///   protein: 30.0,
  ///   carbs: 25.0,
  ///   fats: 10.0,
  ///   date: DateTime.now(),
  /// );

  // ============================================
  // TODO: FACTORY CONSTRUCTOR - From JSON
  // ============================================

  /// TODO: Create factory constructor MealModel.fromJson(Map<String, dynamic> json)
  ///
  /// Expected JSON structure:
  /// {
  ///   "id": "123",
  ///   "user_id": "user456",
  ///   "title": "Chicken Salad",
  ///   "meal_type": "lunch",
  ///   "calories": 350.0,
  ///   "protein": 30.0,
  ///   "carbs": 25.0,
  ///   "fats": 10.0,
  ///   "date": "2024-01-15T12:30:00Z",
  ///   "notes": "Homemade",
  ///   "image_id": "img123",
  ///   "is_ai_generated": true,
  ///   "created_at": "2024-01-15T12:30:00Z",
  ///   "updated_at": "2024-01-15T12:30:00Z"
  /// }
  ///
  /// Implementation:
  /// 1. Extract each field from json map
  /// 2. Cast to correct types
  /// 3. For numeric fields: (json['calories'] as num).toDouble()
  /// 4. For MealType enum:
  ///    MealType.values.firstWhere(
  ///      (e) => e.name == json['meal_type'],
  ///      orElse: () => MealType.snack  // Default if not found
  ///    )
  /// 5. For DateTime: DateTime.parse(json['date'] as String)
  /// 6. For nullable fields: json['notes'] as String?
  /// 7. For bool with default: json['is_ai_generated'] as bool? ?? false
  ///
  /// Note: Database uses snake_case (meal_type, is_ai_generated)
  ///       while Dart uses camelCase (mealType, isAiGenerated)

  // ============================================
  // TODO: TO JSON METHOD
  // ============================================

  /// TODO: Create method Map<String, dynamic> toJson()
  ///
  /// Convert all fields to JSON-compatible format:
  /// - Strings, numbers stay as-is
  /// - Enum to string: mealType.name
  /// - DateTime to ISO string: date.toIso8601String()
  ///
  /// Return Map with snake_case keys to match database:
  /// {
  ///   'id': id,
  ///   'user_id': userId,
  ///   'title': title,
  ///   'meal_type': mealType.name,
  ///   'calories': calories,
  ///   'protein': protein,
  ///   'carbs': carbs,
  ///   'fats': fats,
  ///   'date': date.toIso8601String(),
  ///   'notes': notes,
  ///   'image_id': imageId,
  ///   'is_ai_generated': isAiGenerated,
  ///   'created_at': createdAt.toIso8601String(),
  ///   'updated_at': updatedAt.toIso8601String(),
  /// }

  // ============================================
  // TODO: COPY WITH METHOD
  // ============================================

  /// TODO: Create method MealModel copyWith({...})
  /// All parameters optional and nullable
  /// Return new instance with updated values
  ///
  /// Example:
  /// MealModel copyWith({
  ///   String? id,
  ///   String? userId,
  ///   String? title,
  ///   MealType? mealType,
  ///   double? calories,
  ///   double? protein,
  ///   double? carbs,
  ///   double? fats,
  ///   DateTime? date,
  ///   String? notes,
  ///   String? imageId,
  ///   bool? isAiGenerated,
  ///   DateTime? createdAt,
  ///   DateTime? updatedAt,
  /// }) {
  ///   return MealModel(
  ///     id: id ?? this.id,
  ///     userId: userId ?? this.userId,
  ///     ... (all fields)
  ///   );
  /// }

  // ============================================
  // TODO: GETTER METHODS - Computed properties
  // ============================================

  /// TODO: Create getter String get mealTypeLabel
  /// Convert enum to display-friendly string
  /// Example:
  /// String get mealTypeLabel {
  ///   switch (mealType) {
  ///     case MealType.breakfast:
  ///       return 'Breakfast';
  ///     case MealType.lunch:
  ///       return 'Lunch';
  ///     case MealType.dinner:
  ///       return 'Dinner';
  ///     case MealType.snack:
  ///       return 'Snack';
  ///     case MealType.preWorkout:
  ///       return 'Pre-Workout';
  ///     case MealType.postWorkout:
  ///       return 'Post-Workout';
  ///   }
  /// }

  /// TODO: Create getter double get totalMacros
  /// Sum of protein, carbs, and fats
  /// Example: double get totalMacros => protein + carbs + fats;

  /// TODO: Create getter bool get hasImage
  /// Check if meal has associated image
  /// Example: bool get hasImage => imageId != null;

  /// TODO: OPTIONAL - Create getters for macro percentages
  /// Calculate what percentage of calories come from each macro
  ///
  /// Remember: 1g protein = 4 cal, 1g carbs = 4 cal, 1g fats = 9 cal
  ///
  /// Example:
  /// double get proteinPercentage {
  ///   if (calories == 0) return 0;
  ///   return (protein * 4) / calories * 100;
  /// }
  ///
  /// double get carbsPercentage {
  ///   if (calories == 0) return 0;
  ///   return (carbs * 4) / calories * 100;
  /// }
  ///
  /// double get fatsPercentage {
  ///   if (calories == 0) return 0;
  ///   return (fats * 9) / calories * 100;
  /// }
}
