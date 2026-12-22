#!/usr/bin/env bash
# Run once from the project root: bash tool/setup.sh
set -euo pipefail

if [ -d android ]; then
  echo "android/ already exists, setup has run."
  exit 0
fi

flutter create --org com.example --platforms=android,ios \
  --project-name flutter_cicd_starter .
rm -f lib/main.dart test/widget_test.dart

cat >> android/app/build.gradle.kts <<'GRADLE'

android {
    flavorDimensions += "env"
    productFlavors {
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            manifestPlaceholders["appName"] = "Starter Dev"
        }
        create("prod") {
            dimension = "env"
            manifestPlaceholders["appName"] = "Starter"
        }
    }
}
GRADLE

manifest=android/app/src/main/AndroidManifest.xml
sed -i.bak 's/android:label="[^"]*"/android:label="${appName}"/' "$manifest"
rm "$manifest.bak"

flutter pub get
dart format lib test
