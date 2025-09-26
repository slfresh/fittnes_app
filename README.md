# Flutter Fitness Application

A scalable, maintainable fitness application built with Flutter, Supabase, and Riverpod following Clean Architecture principles.

> ⚠️ **Security Notice**: Never commit real Supabase credentials. Keep `lib/core/constants/supabase_config.dart` with placeholders and load actual keys from environment variables (e.g. `.env`, build configs). Rotate any keys that may have been exposed previously.

## 🏗️ Architecture

This project implements a **Clean Architecture** with a **feature-first** organization:

### Layer Structure
- **Presentation Layer**: UI widgets, screens, and Riverpod providers for state management
- **Domain Layer**: Business entities, repository interfaces, and use cases  
- **Data Layer**: Concrete repository implementations using Supabase

### Key Principles
- **Dependency Rule**: All dependencies point inward
- **Separation of Concerns**: UI, business logic, and data access are decoupled
- **Testability**: Domain layer is framework-independent
- **Scalability**: Feature-first organization supports growth

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Supabase account
- Cursor IDE (recommended)

### Setup Instructions

1. **Clone and Install Dependencies**
   ```bash
   cd fitness_app
   flutter pub get
   ```

2. **Configure Supabase credentials**
   - Create a new Supabase project
   - Copy your project URL and anon key
   - Create a local env file:
     ```bash
     cp env.example .env
     ```
   - Fill in `SUPABASE_URL` and `SUPABASE_ANON_KEY` inside `.env`
   - Execute the SQL schema in `supabase_schema.sql` via Supabase SQL Editor or CLI

3. **Run Code Generation**
   ```bash
   dart run build_runner build
   ```

4. **Start the Application**
   ```bash
   flutter run --dart-define-from-file=.env
   ```

> ℹ️ **Email Redirect**: Update `SUPABASE_REDIRECT_URL` in `.env` (and the Supabase dashboard) to match your platform's deep link. Default: `io.supabase.fitnessapp://login-callback/`.

## 📁 Project Structure

```
lib/
├── core/                  # Shared logic and configuration
│   ├── constants/         # App-wide constants (Supabase config)
│   ├── navigation/        # GoRouter configuration
│   └── theme/             # Global theme and styling
├── features/              # Feature modules
│   ├── auth/              # Authentication feature
│   │   ├── data/          # Data layer: repository impl, providers
│   │   ├── domain/        # Domain layer: entities, repository interfaces
│   │   └── presentation/  # Presentation layer: screens, widgets
│   └── workouts/          # Workout feature (same structure)
├── app.dart               # Root application widget
└── main.dart              # Application entry point
```

## 🗄️ Database Schema

The application uses a PostgreSQL database with the following key tables:

- **profiles**: User profile information
- **workouts**: Workout sessions
- **exercises**: Master list of available exercises
- **workout_exercises**: Junction table linking workouts and exercises
- **exercise_sets**: Individual sets within a workout exercise

### Security
- Row Level Security (RLS) enabled on all tables
- Users can only access their own data
- Public read access for exercises

## 🔧 Technology Stack

### Core Dependencies
- **Flutter**: UI framework
- **Supabase**: Backend-as-a-Service (Auth, Database, Storage)
- **Riverpod**: State management and dependency injection
- **GoRouter**: Declarative navigation
- **Freezed**: Immutable data classes
- **JSON Serializable**: JSON serialization

### Development Tools
- **Build Runner**: Code generation
- **Flutter Lints**: Code quality
- **Cursor IDE**: AI-assisted development
- **Mocktail**: Lightweight mocking for unit tests

## 🎯 Features

### Current Implementation
- ✅ User authentication (sign up, sign in, sign out)
- ✅ Auth-aware navigation
- ✅ Clean architecture foundation
- ✅ Supabase integration
- ✅ Riverpod state management
- ✅ Workout builder draft UI with controller + integration tests
- ✅ Theming refresh for home/login flows
- ✅ Unit/widget tests covering draft controller, workouts UI, routing logic

### Planned Features
- 🔄 Workout creation and management
- 📊 Progress tracking and analytics
- 👥 Social features and sharing
- 📱 Mobile-optimized UI
- 🧪 Comprehensive testing

## 📈 Recent Updates

- Implemented a workout builder screen powered by a `WorkoutDraftController`, including unit and integration tests for adding/editing sets and scheduling.
- Hardened auth-aware routing by extracting helper logic and adding splash → login/home widget tests.
- Added Supabase configuration tests to guarantee env/redirect fallbacks.
- Wrapped Supabase auth repository with new unit tests (using `mocktail`) and allowed dependency injection for easier mocking.
- Refreshed login and home screens to match the vibrant theme and fixed keyboard-safe layout issues.

## 🔧 Development Workflow

### Code Generation
After adding new models or providers:
```bash
dart run build_runner build
```

### Testing
Run the full automated suite (unit + widget + integration):
```bash
flutter test
```

### State Management
- Use `@riverpod` annotation for all providers
- Prefer `AsyncNotifierProvider` for async operations
- Use `StreamProvider` for real-time data

### Navigation
- Use GoRouter for all navigation
- Implement auth-aware routing
- Use `context.go()` for navigation

## 🔒 Security

- Row Level Security (RLS) policies protect user data
- Authentication handled by Supabase Auth
- Secure API endpoints with proper validation
- Environment variables for sensitive configuration

## 📱 Platform Support

- iOS
- Android
- Web (planned)
- Desktop (planned)

## 🤝 Contributing

1. Follow the established architecture patterns
2. Use the provided `.cursorrules` for AI assistance
3. Write tests for new features
4. Update documentation as needed

## 📄 License

This project is licensed under the MIT License.

## 🆘 Support

For questions or issues:
1. Check the `.cursorrules` file for development guidelines
2. Review the architecture documentation
3. Consult the Supabase documentation
4. Create an issue in the repository

---

**Built with ❤️ using Flutter, Supabase, and Clean Architecture**

## 🔜 Next Steps

- Extend workout builder coverage to mock date/time pickers and verify scheduling UX end-to-end.
- Add Supabase workout repository tests to protect table names and CRUD operations.
- Build dashboard stats and quick-action widgets backed by real data.
- Wire up OAuth deep-link handling and add integration smoke tests per platform.