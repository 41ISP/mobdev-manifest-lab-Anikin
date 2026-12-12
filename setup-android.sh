#!/usr/bin/env bash
set -euo pipefail

JAVA_VERSION="17"
ANDROID_CMDTOOLS_VERSION="11076708"
ANDROID_BUILD_TOOLS_VERSION="35.0.0"
ANDROID_PLATFORM_VERSION="36"
GRADLE_VERSION="8.8"
ANDROID_HOME="${HOME}/android-sdk"
CMDTOOLS_DIR="${ANDROID_HOME}/cmdline-tools/latest"

sudo apt-get update -qq
sudo apt-get install -y -qq curl wget unzip zip git openjdk-${JAVA_VERSION}-jdk build-essential lib32stdc++6 lib32z1 libpulse0 xdg-utils ca-certificates gnupg lsb-release jq tree htop

mkdir -p "${CMDTOOLS_DIR}"
wget -q "https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_CMDTOOLS_VERSION}_latest.zip" -O /tmp/android-cmdtools.zip
unzip -q /tmp/android-cmdtools.zip -d "${ANDROID_HOME}/cmdline-tools"
mv "${ANDROID_HOME}/cmdline-tools/cmdline-tools"/* "${CMDTOOLS_DIR}/"
rm -rf "${ANDROID_HOME}/cmdline-tools/cmdline-tools" /tmp/android-cmdtools.zip


export ANDROID_HOME
export PATH="${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin"
yes | sdkmanager --licenses
sdkmanager --install "platforms;android-${ANDROID_PLATFORM_VERSION}" "build-tools;${ANDROID_BUILD_TOOLS_VERSION}" "platform-tools"


echo "Android SDK установлен в ${ANDROID_HOME}"