// TODO: Import necessary packages
// TODO: Import 'package:flutter/material.dart'
// TODO: Import 'package:provider/provider.dart' for state management
// TODO: Import '../../providers/workout_provider.dart'
// TODO: Import '../../providers/meal_provider.dart'
// TODO: Import '../../config/app_theme.dart'
// TODO: Import '../../widgets/common/loading_widget.dart'
// TODO: Import widget files:
//   - 'widgets/stats_card.dart'
//   - 'widgets/activity_chart.dart'
//   - 'widgets/recent_workouts.dart'

/// HomeScreen displays the fitness dashboard with stats and recent activity
/// Shows calorie balance, workout summary, meal summary, and charts
/// Very similar structure to SmartBooks AI's HomeScreen
class HomeScreen extends StatefulWidget {
  // TODO: Create constructor
  // const HomeScreen({super.key});

  // TODO: Create state
  // @override
  // State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO: Implement initState
  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _loadData();
  //   });
  // }

  // TODO: Create _loadData method
  // Future<void> _loadData() async {
  //   // Load both workouts and meals
  //   final workoutProvider = Provider.of<WorkoutProvider>(context, listen: false);
  //   final mealProvider = Provider.of<MealProvider>(context, listen: false);
  //   await Future.wait([
  //     workoutProvider.loadWorkouts(),
  //     mealProvider.loadMeals(),
  //   ]);
  // }

  // TODO: Implement build method
  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     backgroundColor: AppTheme.backgroundColor,
  //     body: SafeArea(
  //       child: RefreshIndicator(
  //         onRefresh: _loadData,
  //         child: // TODO: Use Consumer2 for both WorkoutProvider and MealProvider
  //           Consumer2<WorkoutProvider, MealProvider>(
  //             builder: (context, workoutProvider, mealProvider, child) {
  //               // Show loading if both providers are loading and have no data
  //               if ((workoutProvider.isLoading && workoutProvider.workouts.isEmpty) ||
  //                   (mealProvider.isLoading && mealProvider.meals.isEmpty)) {
  //                 return const LoadingWidget(message: 'Loading your fitness data...');
  //               }
  //
  //               return CustomScrollView(
  //                 slivers: [
  //                   // TODO: Create SliverAppBar with app title "FitTrack AI"
  //                   // Add actions: notifications and settings icons
  //
  //                   // TODO: Create SliverPadding with content:
  //                   SliverPadding(
  //                     padding: const EdgeInsets.all(20),
  //                     sliver: SliverList(
  //                       delegate: SliverChildListDelegate([
  //                         // Row with three StatsCard widgets:
  //                         // 1. Calories Burned (from workouts)
  //                         // 2. Calories Consumed (from meals)
  //                         // 3. Calorie Balance (consumed - burned)
  //
  //                         // ActivityChart widget showing workout/meal trends
  //
  //                         // Recent workouts section
  //                         // RecentWorkouts widget
  //
  //                         // Recent meals section (optional)
  //                       ]),
  //                     ),
  //                   ),
  //                 ],
  //               );
  //             },
  //           ),
  //       ),
  //     ),
  //     floatingActionButton: // TODO: Add FAB to add workout or meal
  //   );
  // }
}
