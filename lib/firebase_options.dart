// File generated manually based on google-services.json.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web; // Si no usas web, igual no causa error
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios; // Si no usas iOS, igual no afecta
      case TargetPlatform.macOS:
        return macos;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  /// WEB (sin datos reales porque no enviaste config web)
  /// Si no usas web, ignóralo.
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    authDomain: 'YOUR_WEB_AUTH_DOMAIN',
    projectId: 'final-2e91a',
    storageBucket: 'final-2e91a.firebasestorage.app',
    messagingSenderId: '746444118380',
    appId: 'YOUR_WEB_APP_ID',
  );

  /// ANDROID (estos datos vienen de tu google-services.json)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCIJWlWlaQBcyz5uN0KbyUy_XyujEotqAo',
    appId: '1:746444118380:android:86030be170142bc3c53b49',
    messagingSenderId: '746444118380',
    projectId: 'final-2e91a',
    storageBucket: 'final-2e91a.firebasestorage.app',
  );

  /// iOS — no tienes archivo para iOS, así que puse valores vacíos
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: '',
    appId: '',
    messagingSenderId: '746444118380',
    projectId: 'final-2e91a',
    storageBucket: 'final-2e91a.firebasestorage.app',
    iosClientId: '',
    iosBundleId: '',
  );

  /// macOS usa la misma config que iOS
  static const FirebaseOptions macos = ios;
}
