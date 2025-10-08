# Fitness Tracker AI 🏋️

A hands-on Flutter learning project where you'll build a complete fitness tracking application with AI-powered features.

## 🎯 Project Overview

This is a **teaching project** designed to help you learn Flutter development by building a real-world fitness tracking app. All files contain detailed TODO comments and step-by-step instructions - **you will implement the actual code yourself**.

## 📱 Expected Outcome

By completing this project, you will build a fully functional fitness tracking app with the following features:

### Core Features
- **Workout Logging**
  - Track exercises with type, duration, calories burned, and intensity
  - View workout history with filtering and sorting
  - Add, edit, and delete workouts
  - Categorize workouts (Cardio, Strength, Yoga, Sports, etc.)

- **Meal Tracking**
  - Log meals with nutrition information (calories, protein, carbs, fats)
  - Track meals by type (Breakfast, Lunch, Dinner, Snack)
  - View daily nutrition summary
  - Add notes and photos for meals

- **AI-Powered Features**
  - Scan food labels using OCR to extract nutrition information
  - Analyze food photos to estimate calories and macros
  - Chat with AI fitness assistant for workout and nutrition advice
  - Auto-categorize workouts using AI

- **Analytics & Reports**
  - Dashboard with workout and nutrition statistics
  - Visual charts for activity tracking
  - AI-generated fitness insights and recommendations
  - Progress tracking and goal monitoring

### Technical Skills You'll Learn
- **State Management** with Provider pattern
- **Backend Integration** with Supabase (database, authentication)
- **AI Integration** with OpenAI API (GPT models)
- **Image Processing** and OCR for food label scanning
- **Data Modeling** (JSON serialization, factory constructors, enums)
- **Flutter UI** (navigation, forms, charts, cards)
- **Asynchronous Programming** (async/await, Futures)
- **Error Handling** and loading states

## 🛠️ Prerequisites

Before starting this project, make sure you have:

1. **Flutter SDK** installed (3.0.0 or higher)
   ```bash
   flutter --version
   ```

2. **Basic Flutter Knowledge**
   - StatelessWidget vs StatefulWidget
   - Basic widgets (Container, Column, Row, Text, etc.)
   - Basic Dart syntax (classes, functions, variables)

3. **Code Editor**
   - VS Code with Flutter extension, OR
   - Android Studio with Flutter plugin

4. **Mobile Device or Emulator**
   - Android emulator, iOS simulator, or physical device

## 📦 Required Dependencies

You'll need to add these packages to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  provider: ^6.0.5

  # Backend & Database
  supabase_flutter: ^2.0.0

  # AI & HTTP
  http: ^1.1.0

  # Image Processing
  image_picker: ^1.0.4
  google_ml_kit: ^0.15.0

  # UI Components
  fl_chart: ^0.65.0
  intl: ^0.18.1

  # Utilities
  uuid: ^4.0.0
```

Install dependencies:
```bash
flutter pub get
```

## 🔑 Setup Requirements

### 1. Supabase Setup (Backend Database)

1. Create a free account at [supabase.com](https://supabase.com)
2. Create a new project
3. Get your project credentials:
   - Project URL
   - Anon/Public API Key
4. Create the following tables in your Supabase database:

**workouts table:**
```sql
CREATE TABLE workouts (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  title TEXT NOT NULL,
  exercise_type TEXT NOT NULL,
  duration INTEGER NOT NULL,
  calories_burned DECIMAL,
  intensity TEXT NOT NULL,
  date TIMESTAMP NOT NULL,
  notes TEXT,
  is_ai_generated BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

**meals table:**
```sql
CREATE TABLE meals (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID REFERENCES auth.users NOT NULL,
  title TEXT NOT NULL,
  meal_type TEXT NOT NULL,
  calories DECIMAL NOT NULL,
  protein DECIMAL,
  carbs DECIMAL,
  fats DECIMAL,
  date TIMESTAMP NOT NULL,
  notes TEXT,
  image_id TEXT,
  is_ai_generated BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

### 2. OpenAI API Setup (AI Features)

1. Create an account at [platform.openai.com](https://platform.openai.com)
2. Generate an API key from the API Keys section
3. Add billing information (required for API access)
4. **Note:** API calls will incur costs - start with a small credit limit

### 3. Configuration

Update `core/constants/app_constants.dart` with your credentials:

```dart
// Supabase Configuration
static const String supabaseUrl = 'YOUR_SUPABASE_URL';
static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

// OpenAI Configuration
static const String openAiApiKey = 'YOUR_OPENAI_API_KEY';
```

**⚠️ IMPORTANT SECURITY NOTE:**
- **NEVER commit API keys to version control**
- Use environment variables or flutter_dotenv for production apps
- For learning purposes, you can hardcode keys but keep the project private

## 🚀 Getting Started

1. **Clone or download this project**

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Set up your backend** (Supabase tables and credentials)

4. **Set up your API keys** (OpenAI)

5. **Start implementing!**
   - Begin with `lib/main.dart`
   - Follow the TODO comments in each file
   - Implement features step-by-step

6. **Run the app:**
   ```bash
   flutter run
   ```

## 📚 Project Structure

```
lib/
├── config/
│   └── app_theme.dart              # Theme configuration
├── core/
│   ├── constants/
│   │   └── app_constants.dart      # App-wide constants
│   └── utils/
│       ├── duration_formatter.dart # Duration formatting utilities
│       └── number_formatter.dart   # Number formatting utilities
├── data/
│   ├── models/                     # Data models
│   │   ├── workout_model.dart
│   │   ├── meal_model.dart
│   │   └── ai_message_model.dart
│   └── services/                   # Backend & API services
│       ├── supabase_service.dart
│       ├── ai_service.dart
│       └── ocr_service.dart
├── providers/                      # State management
│   ├── workout_provider.dart
│   ├── meal_provider.dart
│   ├── ai_chat_provider.dart
│   ├── theme_provider.dart
│   └── reports_provider.dart
├── screens/                        # UI screens
│   ├── home/
│   ├── workouts/
│   ├── meals/
│   ├── ai_chat/
│   └── reports/
├── widgets/
│   └── common/                     # Reusable widgets
└── main.dart                       # App entry point
```

## 💡 Learning Tips

1. **Start with the basics:**
   - Implement models first (understand data structure)
   - Then services (understand backend interaction)
   - Then providers (understand state management)
   - Finally UI screens (putting it all together)

2. **Read the comments carefully:**
   - Each TODO has detailed instructions
   - Examples are provided for complex concepts
   - Cross-references point to similar implementations

3. **Test frequently:**
   - Run the app after implementing each major feature
   - Use `print()` statements to debug
   - Test error cases (no internet, API failures)

4. **Don't skip steps:**
   - Follow the TODOs in order
   - Each file builds on concepts from previous files
   - Understanding flows from simple to complex

5. **Reference materials:**
   - Flutter documentation: [docs.flutter.dev](https://docs.flutter.dev)
   - Provider package: [pub.dev/packages/provider](https://pub.dev/packages/provider)
   - Supabase docs: [supabase.com/docs](https://supabase.com/docs)
   - OpenAI docs: [platform.openai.com/docs](https://platform.openai.com/docs)

## 🎓 Assessment Criteria

Your completed project should:
- ✅ Successfully compile and run without errors
- ✅ Implement all core features (workout logging, meal tracking, AI chat)
- ✅ Use Provider for state management correctly
- ✅ Connect to Supabase and perform CRUD operations
- ✅ Integrate OpenAI API for AI features
- ✅ Handle loading states and errors gracefully
- ✅ Follow Flutter best practices and conventions
- ✅ Have a clean, user-friendly interface

## 📝 Submission Guidelines

When submitting your completed project:
1. Remove all API keys from the code
2. Include a `.env.example` file showing required environment variables
3. Document any additional features you implemented
4. Include screenshots of your working app
5. Write a brief reflection on what you learned

## 🆘 Common Issues & Solutions

**Issue: Supabase connection fails**
- ✅ Check that your URL and API key are correct
- ✅ Verify your internet connection
- ✅ Check Supabase dashboard for service status

**Issue: OpenAI API errors**
- ✅ Verify your API key is valid
- ✅ Check that billing is set up on your OpenAI account
- ✅ Ensure you haven't exceeded rate limits

**Issue: OCR not working**
- ✅ Grant camera permissions in your device settings
- ✅ Use clear, well-lit photos of food labels
- ✅ Check Google ML Kit setup is correct

**Issue: App crashes on startup**
- ✅ Run `flutter clean && flutter pub get`
- ✅ Check that all dependencies are properly installed
- ✅ Verify Supabase initialization in main.dart

## 📞 Support

If you encounter issues:
1. Check the TODO comments - they often contain hints
2. Review Flutter documentation
3. Search for error messages online
4. Ask your instructor for guidance

---

**Good luck and happy coding! 🚀**

Remember: The goal is to learn by doing. Take your time, read the instructions carefully, and don't hesitate to experiment!
