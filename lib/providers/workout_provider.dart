// TODO: Import necessary packages
// TODO: Import 'package:flutter/foundation.dart' for ChangeNotifier
// TODO: Import '../data/models/workout_model.dart'
// TODO: Import '../data/services/supabase_service.dart'

/// WorkoutProvider manages workout state for the entire app
/// Uses Provider pattern (ChangeNotifier) to notify UI of data changes
/// This is very similar to TransactionProvider from SmartBooks AI
class WorkoutProvider extends ChangeNotifier {
  // ============================================
  // TODO: DEPENDENCIES
  // ============================================

  /// TODO: Create SupabaseService instance
  /// Hint: final SupabaseService _supabaseService = SupabaseService.instance;

  // ============================================
  // TODO: STATE VARIABLES
  // Private variables that store the current state
  // ============================================

  /// TODO: Create private list to store all workouts
  /// Hint: List<WorkoutModel> _workouts = [];

  /// TODO: Create private loading state flag
  /// Hint: bool _isLoading = false;

  /// TODO: Create private error message variable
  /// Hint: String? _error;

  // ============================================
  // TODO: GETTERS
  // Public read-only access to private state
  // ============================================

  /// TODO: Create getter for workouts list
  /// Hint: List<WorkoutModel> get workouts => _workouts;

  /// TODO: Create getter for loading state
  /// Hint: bool get isLoading => _isLoading;

  /// TODO: Create getter for error message
  /// Hint: String? get error => _error;

  // ============================================
  // TODO: COMPUTED GETTERS
  // Calculate values from current state
  // ============================================

  /// TODO: Create getter for total calories burned (all workouts)
  /// Hint: double get totalCaloriesBurned =>
  ///   _workouts.fold(0, (sum, w) => sum + w.caloriesBurned);

  /// TODO: Create getter for total workout duration in minutes
  /// Hint: int get totalDuration =>
  ///   _workouts.fold(0, (sum, w) => sum + w.duration);

  /// TODO: Create getter for total workout count
  /// Hint: int get workoutCount => _workouts.length;

  /// TODO: Create getter for average workout duration
  /// Check if workoutCount > 0 to avoid division by zero
  /// Hint: double get avgDuration =>
  ///   workoutCount > 0 ? totalDuration / workoutCount : 0;

  /// TODO: Create getter for average calories per workout
  /// Hint: double get avgCalories =>
  ///   workoutCount > 0 ? totalCaloriesBurned / workoutCount : 0;

  /// TODO: Create getter for workout stats by exercise type
  /// Returns Map<String, Map<String, dynamic>> with stats per category
  /// Example:
  /// Map<String, Map<String, dynamic>> get statsByExerciseType {
  ///   final Map<String, Map<String, dynamic>> stats = {};
  ///   for (var workout in _workouts) {
  ///     if (!stats.containsKey(workout.exerciseType)) {
  ///       stats[workout.exerciseType] = {
  ///         'count': 0,
  ///         'duration': 0,
  ///         'calories': 0.0,
  ///       };
  ///     }
  ///     stats[workout.exerciseType]!['count']++;
  ///     stats[workout.exerciseType]!['duration'] += workout.duration;
  ///     stats[workout.exerciseType]!['calories'] += workout.caloriesBurned;
  ///   }
  ///   return stats;
  /// }

  // ============================================
  // TODO: LOAD WORKOUTS
  // Fetch workouts from database
  // ============================================

  /// TODO: Create async method to load workouts
  /// Future<void> loadWorkouts({
  ///   DateTime? startDate,
  ///   DateTime? endDate,
  /// }) async
  ///
  /// Implementation (same pattern as TransactionProvider):
  /// 1. Set _isLoading = true, _error = null
  /// 2. Call notifyListeners()
  /// 3. In try block:
  ///    - Fetch workouts from _supabaseService
  ///    - Assign to _workouts
  ///    - Set _error = null
  /// 4. In catch block:
  ///    - Set _error = e.toString()
  /// 5. In finally block:
  ///    - Set _isLoading = false
  ///    - Call notifyListeners()

  // ============================================
  // TODO: ADD WORKOUT
  // Create new workout in database
  // ============================================

  /// TODO: Create method to add workout
  /// Future<void> addWorkout(WorkoutModel workout) async
  ///
  /// Implementation:
  /// 1. Call _supabaseService.createWorkout(workout)
  /// 2. Insert returned workout at beginning of _workouts list
  /// 3. Call notifyListeners()
  /// 4. Wrap in try-catch
  /// 5. On error, set _error and rethrow

  // ============================================
  // TODO: UPDATE WORKOUT
  // Modify existing workout in database
  // ============================================

  /// TODO: Create method to update workout
  /// Future<void> updateWorkout(WorkoutModel workout) async
  ///
  /// Implementation:
  /// 1. Call _supabaseService.updateWorkout(workout)
  /// 2. Find workout in _workouts by ID
  /// 3. Replace with updated workout
  /// 4. Call notifyListeners()
  /// 5. Handle errors

  // ============================================
  // TODO: DELETE WORKOUT
  // Remove workout from database
  // ============================================

  /// TODO: Create method to delete workout
  /// Future<void> deleteWorkout(String workoutId) async
  ///
  /// Implementation:
  /// 1. Call _supabaseService.deleteWorkout(workoutId)
  /// 2. Remove from _workouts list using removeWhere
  /// 3. Call notifyListeners()
  /// 4. Handle errors

  // ============================================
  // TODO: FILTER METHODS
  // Get workouts matching certain criteria
  // ============================================

  /// TODO: Create method to get workouts by exercise type
  /// List<WorkoutModel> getWorkoutsByType(String exerciseType) {
  ///   return _workouts.where((w) => w.exerciseType == exerciseType).toList();
  /// }

  /// TODO: Create method to get workouts by intensity
  /// List<WorkoutModel> getWorkoutsByIntensity(IntensityLevel intensity) {
  ///   return _workouts.where((w) => w.intensity == intensity).toList();
  /// }

  /// TODO: Create method to get workouts by date range
  /// List<WorkoutModel> getWorkoutsByDateRange(
  ///   DateTime start,
  ///   DateTime end,
  /// ) {
  ///   return _workouts
  ///     .where((w) =>
  ///       w.date.isAfter(start.subtract(const Duration(days: 1))) &&
  ///       w.date.isBefore(end.add(const Duration(days: 1))))
  ///     .toList();
  /// }

  // ============================================
  // TODO: UTILITY METHODS
  // ============================================

  /// TODO: Create method to clear error
  /// void clearError() {
  ///   _error = null;
  ///   notifyListeners();
  /// }
}
