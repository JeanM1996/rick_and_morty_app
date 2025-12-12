#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

echo "🚀 Initializing Rick and Morty App..."

echo "📦 Installing dependencies..."
flutter pub get

echo "🌍 Generating localization files..."
flutter gen-l10n

echo "🏭 Generating code (Hive adapters, etc.)..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "✅ Initialization complete! You can now run the app with 'flutter run'."
