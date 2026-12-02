#!/usr/bin/env bash
# Suguya değişiklik testi: 1 iPhone (clara), 1 Android (awa), 1 geniş ekran web (moussa).
# Kullanım: bash suguya/run-change.sh <değişiklik dosyası.md> [ref]
# Değişiklik dosyası yalnız test adımlarını içerir (gizli bilgi yok: çalıştırma girdileri açıktır).
# Kişileri daraltmak için: IOS=none ANDROID=awa WEB=none bash suguya/run-change.sh ...
set -euo pipefail
CHANGE=${1:?değişiklik dosyası gerekli}; REF=${2:-main}
[ -s "$CHANGE" ] || { echo "boş dosya: $CHANGE"; exit 1; }
NODE24='N=$(ls -d $RUNNER_TOOL_CACHE/node/24.*/*/bin 2>/dev/null | sort -V | tail -1); if [ -n "$N" ]; then export PATH=$N:$PATH; elif command -v brew >/dev/null; then brew install -q node@24 && export PATH=/opt/homebrew/opt/node@24/bin:$PATH; else sudo npx -y n 24 >/dev/null && hash -r; fi; node -v && npm -v && npm ci --ignore-scripts --no-audit --no-fund'
IOS_BUILD="$NODE24"' && node scripts/sync-mobile-production.mjs ios && G=ios/App/App/GoogleService-Info.plist && { [ -f $G ] || { plutil -create xml1 $G && plutil -insert BUNDLE_ID -string placeholder.invalid $G; }; } && xcodebuild -project ios/App/App.xcodeproj -scheme App -configuration Debug -sdk iphonesimulator -destination "generic/platform=iOS Simulator" -derivedDataPath dd EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO build'
ANDROID_BUILD="$NODE24"' && export JAVA_HOME=${JAVA_HOME_21_X64:-$JAVA_HOME} && node scripts/sync-mobile-production.mjs android && cd android && bash ./gradlew assembleDebug --no-daemon'
gh workflow run agent-testers.yml -R kadirmertozden/suguya-mobile-testers \
  -f source_repo=kadirmertozden/ANKAVERSE-Suguya -f ref="$REF" -f app_dir=. \
  -f app_id=com.ankaverse.suguya -f framework=capacitor \
  -f ios_build="$IOS_BUILD" -f ios_app_path=dd/Build/Products/Debug-iphonesimulator/App.app \
  -f android_build="$ANDROID_BUILD" -f apk_path=android/app/build/outputs/apk/debug/app-debug.apk \
  -f ios_personas="${IOS:-clara}" -f android_personas="${ANDROID:-awa}" \
  -f web_personas="${WEB:-moussa}" -f web_url=https://suguya.com/bf \
  -f brief=briefs/suguya-change.md -f bug_report="$(cat "$CHANGE")" \
  -f llm_base_url=https://openrouter.ai/api -f model="${MODEL:-anthropic/claude-sonnet-5.5}"
