class AppConfig {
  // Android emulator  -> http://10.0.2.2/plantkar_api
  // Real phone (same Wi-Fi as your PC) -> http://YOUR_PC_IP/plantkar_api  (e.g. 192.168.1.5)
  // Chrome / Windows desktop -> http://localhost/plantkar_api
  static const String baseUrl = 'http://10.0.2.2/plantkar_api';

  // Plant background image. Replace with your own asset if you like.
  static const String plantBg =
      'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=1200';
}
