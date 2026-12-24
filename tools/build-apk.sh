#!/usr/bin/env bash
# Membangun APK debug dari file web di root repo memakai Capacitor.
set -euo pipefail
[ -f index.html ] || { echo "index.html tidak ditemukan di root repo"; exit 1; }
rm -rf www android node_modules package.json package-lock.json capacitor.config.json
mkdir -p www
cp index.html sw.js manifest.webmanifest icon-*.png www/
[ -d fonts ] && cp -r fonts www/
[ -d data ] && cp -r data www/
cat > package.json <<'EOF'
{"name":"kirana-baca-alquran","version":"1.0.0","private":true,"dependencies":{"@capacitor/android":"^6.2.0","@capacitor/cli":"^6.2.0","@capacitor/core":"^6.2.0","@capacitor/geolocation":"^6.0.1","@capacitor/haptics":"^6.0.2","@capacitor/local-notifications":"^6.1.0"}}
EOF
cat > capacitor.config.json <<'EOF'
{"appId":"id.kirana.bacaalquran","appName":"Kirana Baca Al-Qur’an","webDir":"www","plugins":{"CapacitorHttp":{"enabled":true}}}
EOF
npm install --no-audit --no-fund
npx cap add android
npx cap sync android
RES=android/app/src/main/res
if command -v convert >/dev/null 2>&1; then
  for pair in mdpi:48 hdpi:72 xhdpi:96 xxhdpi:144 xxxhdpi:192; do
    d=${pair%%:*}; s=${pair##*:}
    for n in ic_launcher ic_launcher_round; do convert icon-512.png -resize "${s}x${s}" "$RES/mipmap-$d/$n.png" || true; done
  done
  rm -f "$RES"/mipmap-anydpi-v26/ic_launcher*.xml
fi
M=android/app/src/main/AndroidManifest.xml
sed -i 's#</manifest>#    <uses-permission android:name="android.permission.POST_NOTIFICATIONS" />\n    <uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />\n    <uses-permission android:name="android.permission.VIBRATE" />\n</manifest>#' "$M"
cd android
chmod +x gradlew
./gradlew assembleDebug --no-daemon
cd ..
cp android/app/build/outputs/apk/debug/app-debug.apk kirana-baca-alquran.apk
ls -l kirana-baca-alquran.apk
