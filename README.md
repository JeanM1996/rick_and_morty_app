# Rick and Morty App
![Coverage](coverage_badge.svg)

A Flutter application that integrates with the Rick and Morty API to display characters and allows users to save their favorites with custom names.

#  BY Jean Paul Mosquera Arevalo

## Features

-   **Character List**: Browse characters from the show with infinite scrolling.
-   **Search**: Filter characters by name.
-   **Favorites**: Save your favorite characters locally using Hive.
-   **Custom Names**: Assign custom nicknames to your favorite characters.
-   **Offline Support**: Caching characters with Hive.
-   **Internationalization (i18n)**: Support for English and Spanish.
-   **Language Switcher**: Toggle languages dynamically from the main screen.
-   **Theme Switcher**: Toggle between Light and Dark modes.
-   **Advanced Filtering**: Filter characters by Status and Gender.
-   **Social Sharing**: Share character details with friends.
-   **Animations**: Smooth page transitions and hero animations.
-   **Responsive Design**: Optimized layouts for Mobile (List) and Desktop (Grid).
-   **Dark Mode**: Themed with Rick and Morty colors.

## Architecture

This project follows **Clean Architecture** principles:

-   **Domain Layer**: Entities, Use Cases, Repository Interfaces.
-   **Data Layer**: Models, Data Sources (Remote/Local), Repository Implementations.
-   **Presentation Layer**: Pages, Widgets, Cubits (State Management).

## Tech Stack

-   **Flutter**: UI Framework.
-   **Flutter Bloc (Cubit)**: State Management.
-   **Dio**: HTTP Client.
-   **Hive**: Local Database.
-   **GoRouter**: Navigation.
-   **GetIt**: Dependency Injection.
-   **CachedNetworkImage**: Image Caching.

## Prerequisites

-   **Flutter SDK**: 3.29.0 or higher (Dart SDK 3.9.2+)

## Technical Decisions

### Architecture: Clean Architecture
The project follows **Clean Architecture** principles to ensure separation of concerns, scalability, and testability.
-   **Domain Layer**: Contains the business logic (Entities, Use Cases, Repository Interfaces). It is completely independent of external libraries.
-   **Data Layer**: Handles data retrieval (API calls, Local Storage) and implementation of repositories. It converts raw data (Models) into domain objects (Entities).
-   **Presentation Layer**: Manages the UI and State. It interacts with the Domain layer via Use Cases.

### State Management: Flutter BLoC (Cubit)
We chose **Cubit** (from `flutter_bloc`) for its simplicity and effectiveness in managing state.
-   **Predictability**: State changes are explicit and easy to track.
-   **Separation**: UI components are purely reactive and do not contain business logic.
-   **Testing**: Cubits are easily testable as they emit a stream of states.

### Navigation: GoRouter
**GoRouter** was selected for its declarative routing capabilities.
-   **Deep Linking**: Supports direct navigation to specific screens (e.g., `/api-list/detail`).
-   **Page Transitions**: Simplifies the implementation of custom animations (Slide, Fade).
-   **Parameter Handling**: Easy passing of objects and parameters between routes.

### Networking: Dio
**Dio** is used over the standard `http` package for its advanced features.
-   **Interceptors**: Allows for global error handling and request modification.
-   **Ease of Use**: Simplified API for handling query parameters and JSON serialization.
-   **Robustness**: Better handling of timeouts and connection errors.

### Local Storage: Hive
**Hive** is used for persisting favorite characters.
-   **Performance**: Extremely fast key-value database, ideal for mobile devices.
-   **NoSQL**: Flexible schema-less storage that maps well to Dart objects.
-   **Lightweight**: Minimal overhead compared to SQLite.

### UI/UX Design
-   **Material 3**: Implements the latest Material Design guidelines for a modern, cohesive look.
-   **Responsive Layouts**: Uses `SliverGrid` and `SliverList` to automatically adapt the UI for Mobile (Portrait) and Desktop/Tablet (Landscape) screens.
-   **Animations**:
    -   **Hero**: Provides visual continuity when transitioning between list and detail views.
    -   **SlideTransition**: Custom page transitions add a polished, native feel.
-   **Feedback**: Interactive elements (buttons, cards) provide immediate visual feedback (ripples, elevation changes).

### Internationalization (i18n)
-   **Standardization**: Uses `flutter_localizations` and ARB files.
-   **Scalability**: Adding new languages is as simple as creating a new `.arb` file.
-   **Context**: All user-facing text is extracted, ensuring a consistent experience across locales.

## Getting Started

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd rick_and_morty_app
    ```

2.  **Initialize the project**:
    Run the initialization script to install dependencies and generate necessary code:
    ```bash
    ./init.sh
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

## Code Generation

This project uses `build_runner` for Hive adapters. If you modify the models, run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## Localization

To generate localization files after modifying `.arb` files, run:

```bash
flutter gen-l10n
```
