# PlantKar - Flutter + Laragon (PHP + MySQL)

## 1. Backend (Laragon)
1. Start Laragon -> Start All (Apache + MySQL).
2. Copy folder `backend/plantkar_api` to `C:\laragon\www\plantkar_api`.
3. Open http://localhost/phpmyadmin -> Import -> choose `database.sql` -> Go.
   (This creates database `plantkar`, tables, and 14 sample crops.)
4. Test: http://localhost/plantkar_api/recommend.php should answer {"success":false,"message":"Not logged in"} - that means the API works.
   If your MySQL has a password, edit it in config.php.

## 2. Flutter app
1. Run:  flutter create plantkar
2. Replace its `lib/` folder and `pubspec.yaml` with the ones from `flutter_app/`.
3. Android: open android/app/src/main/AndroidManifest.xml and
   - above <application> add:  <uses-permission android:name="android.permission.INTERNET"/>
   - inside <application ...> add:  android:usesCleartextTraffic="true"
4. Edit lib/config.dart -> baseUrl
   - Emulator: http://10.0.2.2/plantkar_api
   - Real phone: http://<your PC IP>/plantkar_api (same Wi-Fi; allow Apache in Windows Firewall)
5. flutter pub get
6. flutter run

## Screens
Splash -> Login / Register -> Home (plant background + info cards) -> Crop Advice -> Profile
