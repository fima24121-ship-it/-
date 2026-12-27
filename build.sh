#!/usr/bin/env bash
set -euo pipefail
GRADLE_VERSION=8.1.1
GRADLE_DIR=".gradle-dist/gradle-${GRADLE_VERSION}"
mkdir -p .gradle-dist
if [[ ! -x "${GRADLE_DIR}/bin/gradle" ]]; then
  echo "Downloading Gradle ${GRADLE_VERSION}..."
  curl -fL --retry 5 "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" -o .gradle-dist/gradle.zip
  unzip -q -o .gradle-dist/gradle.zip -d .gradle-dist
  rm .gradle-dist/gradle.zip
fi
"${GRADLE_DIR}/bin/gradle" --no-daemon clean build
echo "Build successful. JAR: build/libs/"
