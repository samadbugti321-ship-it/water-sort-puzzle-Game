#!/usr/bin/env bash
set -e
npm install
npx cap add android || true
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleRelease bundleRelease
echo "APK: android/app/build/outputs/apk/release/"
echo "AAB: android/app/build/outputs/bundle/release/"
