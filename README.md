# Recipe Finder App - Flutter Assignment

A comprehensive Flutter application for browsing and managing recipes using TheMealDB API. Built with clean architecture, Riverpod state management, modern Zomato-style UI, and comprehensive testing.

## 🚀 Features

### Recipe List Page
- ✅ Grid and List view toggle with smooth animations
- ✅ Search recipes with 500ms debounce
- ✅ **Modern filter UI** - Zomato-style bottom sheet with chips
- ✅ Filter by category and cuisine area (with proper logic)
- ✅ Sort by name (A-Z, Z-A) via bottom sheet
- ✅ Active filter chips with individual remove
- ✅ Clear all filters functionality
- ✅ Shimmer loading effects
- ✅ Hero animations for navigation
- ✅ Offline support with cached recipes

### Recipe Detail Page
- ✅ Tabbed interface (Overview, Ingredients, Instructions)
- ✅ Embedded YouTube video player
- ✅ Interactive image viewer with zoom
- ✅ Favorite toggle with animation
- ✅ Numbered step-by-step instructions
- ✅ Beautiful UI with Material Design 3

### Favorites Page
- ✅ Display all favorited recipes
- ✅ Swipe to remove with undo functionality
- ✅ Persistent storage using Hive
- ✅ Empty state with meaningful message

## 🏗️ Architecture

### Clean Architecture Layers
```
lib/
├── core/
│   ├── constants/       # App-wide constants (no hardcoded strings!)
│   └── theme/           # App theme configuration
├── features/
│   └── recipes/
│       ├── data/
│       │   ├── datasources/   # API & Local storage
│       │   ├── models/        # Data models with fromJson/toJson
│       │   └── repositories/  # Repository pattern
│       ├── presentation/
│       │   ├── pages/         # UI screens
│       │   └── widgets/       # Reusable widgets
│       └── providers/         # Riverpod providers (state management)
└── main.dart
```

### Design Principles
- ✅ **SOLID Principles**: Single responsibility, dependency injection, interface segregation
- ✅ **Clean Code**: Meaningful names, no hardcoded strings, proper documentation
- ✅ **Separation of Concerns**: Clear distinction between UI, business logic, and data layers
- ✅ **Dependency Injection**: Using Riverpod for DI
- ✅ **Null Safety**: Fully null-safe codebase

## 📦 Dependencies

### Core
- `flutter_riverpod: ^2.6.1` - State management
- `dio: ^5.7.0` - HTTP client
- `equatable: ^2.0.7` - Value equality

### Storage
- `hive: ^2.2.3` - Local storage
- `hive_flutter: ^1.1.0` - Hive Flutter integration
- `path_provider: ^2.1.5` - Path provider

### UI
- `cached_network_image: ^3.4.1` - Image caching
- `shimmer: ^3.0.0` - Loading skeleton
- `photo_view: ^0.15.0` - Image viewer
- `youtube_player_flutter: ^9.1.1` - YouTube player

### Dev Dependencies
- `mockito: ^5.4.4` - Mocking for tests
- `build_runner: ^2.4.13` - Code generation
- `hive_generator: ^2.0.1` - Hive adapter generation

## 🧪 Testing

### Unit Tests (8 tests)
1. ✅ RecipeModel serialization/deserialization
2. ✅ RecipeModel copyWith functionality
3. ✅ RecipeModel null handling
4. ✅ CategoryModel serialization
5. ✅ API service search recipes
6. ✅ API service get recipe by ID
7. ✅ API service error handling
8. ✅ RecipeListState filter counting

### Widget Tests (4 tests)
1. ✅ RecipeGridCard display and interaction
2. ✅ RecipeListCard display and interaction
3. ✅ Shimmer grid loading
4. ✅ Shimmer list loading

### Running Tests
```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

## 🎨 Design Features

- **Material Design 3** with custom color scheme
- **Smooth animations** for view mode switching and favorites
- **Hero transitions** between list and detail pages
- **Shimmer effects** for loading states
- **Responsive layout** adapting to different screen sizes
- **Beautiful cards** with shadows and rounded corners

## 🚦 Getting Started

### Prerequisites
- Flutter SDK (3.8.0 or higher)
- Dart SDK (3.8.0 or higher)
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd posh_assignment
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

### Building APK
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# APK will be available at: build/app/outputs/flutter-apk/app-release.apk
```

## 📱 API Integration

Using TheMealDB API:
- Search recipes: `https://www.themealdb.com/api/json/v1/1/search.php?s={query}`
- Filter by category: `https://www.themealdb.com/api/json/v1/1/filter.php?c={category}`
- Filter by area: `https://www.themealdb.com/api/json/v1/1/filter.php?a={area}`
- Get recipe details: `https://www.themealdb.com/api/json/v1/1/lookup.php?i={id}`
- List categories: `https://www.themealdb.com/api/json/v1/1/categories.php`
- List areas: `https://www.themealdb.com/api/json/v1/1/list.php?a=list`

## 💾 Offline Support

- **Recipe caching**: All viewed recipes are cached using Hive
- **Favorites persistence**: Favorites are stored locally and survive app restarts
- **Offline fallback**: When API fails, app shows cached recipes

## 🎯 Key Features Checklist

- [x] Recipe list with grid/list view
- [x] Search with debounce
- [x] Category and area filters
- [x] Sorting (A-Z, Z-A)
- [x] Shimmer loading effects
- [x] Recipe detail with tabs
- [x] YouTube video player
- [x] Image zoom viewer
- [x] Favorite functionality
- [x] Persistent favorites
- [x] Offline support
- [x] Hero animations
- [x] No hardcoded strings
- [x] Clean architecture
- [x] Riverpod state management
- [x] Unit tests (8+)
- [x] Widget tests (4+)
- [x] Error handling
- [x] Responsive UI

## 📝 Code Quality

- ✅ Flutter lints enabled
- ✅ No hardcoded strings (using constants)
- ✅ Proper error handling
- ✅ Null safety throughout
- ✅ Clear separation of concerns
- ✅ Meaningful variable and function names
- ✅ DRY principle followed
- ✅ Proper documentation

## 🎓 Learning Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [TheMealDB API](https://www.themealdb.com/api.php)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

## 👨‍💻 Developer

This app was built as part of a Flutter assignment demonstrating:
- Advanced Flutter development skills
- Clean architecture implementation
- State management with Riverpod
- Testing best practices
- UI/UX design principles

## 📄 License

This project is created for educational purposes.
