# Project instructions
- Flutter app with `dev` and `prod` flavors; entry points are `lib/main_<flavor>.dart`.
- Pass configuration through `AppConfig`; do not read flavor from globals.
- Prefer small widgets with `const` constructors.
- No `print`; code must pass `flutter analyze --fatal-infos`.
- Every behavior change needs a test.
- Never commit secrets, keys or signing files.
