# Flutter CI/CD Starter

Flavors (Android), strict linting, tests, GitHub Actions and Copilot instructions.

## Setup

    bash tool/setup.sh

## Run

    flutter run --flavor dev -t lib/main_dev.dart
    flutter run --flavor prod -t lib/main_prod.dart

## Checks

    flutter analyze --fatal-infos
    flutter test

## Not included yet

iOS flavors (needs Xcode schemes) and release signing.
