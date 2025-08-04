#!/bin/bash

# Script para construir APK de acopiapp
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-arm64
export ANDROID_HOME=/opt/android-sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools

echo "🚀 Iniciando build de APK para acopiapp..."

cd /app

echo "📦 Construyendo aplicación Next.js..."
npm run build

echo "🔄 Sincronizando con Capacitor..."
npx cap sync

echo "🏗️ Construyendo APK debug..."
cd android
./gradlew assembleDebug

if [ $? -eq 0 ]; then
    echo "✅ APK construida exitosamente!"
    echo "📍 Ubicación: /app/android/app/build/outputs/apk/debug/app-debug.apk"
else
    echo "❌ Error al construir APK"
    exit 1
fi