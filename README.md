
Medicine Reminder - Ready-to-upload (Codemagic) - v2

This archive contains a Flutter project prepared for upload to Codemagic via 'Add URL manually' or GitHub.
It includes:
 - Project source
 - codemagic.yaml configured to build an Android APK (recipients set to your email)
 - app name set to "منبه الدواء"
 - placeholder icon in assets/icons/icon.png and android mipmap

How to use:
1) Upload this zip to a public file host (or GitHub repo) and use the public URL in Codemagic "Add URL manually".
2) OR upload project files to a GitHub repository and connect Codemagic to that repo.

Notes:
- The project includes flutter_local_notifications scheduling code and a callback to handle taps.
- Ringtone picker is placeholder; full ringtone selection needs extra plugin setup on Android.
- Building requires Flutter and Android toolchain when building locally.
