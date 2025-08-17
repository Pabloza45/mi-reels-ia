# Proyecto + CI listos (APK & AAB)

Sube esta carpeta a **GitHub** tal cual. Luego, en **Actions**, ejecuta:
- Build Android APK (Debug) → descarga `app-debug.apk` desde Artifacts.
- Build Android APK (Release, demo-signed) → descarga `app-release.apk`.
- Build Android AAB (Release, demo-signed) → descarga `app-release.aab` (para Play Console, pistas internas).

Firma DEMO solo para pruebas. Para producción, usa tu keystore real con GitHub Secrets.
