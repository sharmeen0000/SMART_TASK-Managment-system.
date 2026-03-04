import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        // Android is configured via google-services.json
        return android;
      case TargetPlatform.iOS:
        // iOS is configured via GoogleService-Info.plist
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD-8aL49DKRcF6srVn0c7cwWJIQgtnBWDI',
    appId: '1:509625779100:web:f1253d4b3de38ccb853e59',
    messagingSenderId: '509625779100',
    projectId: 'project-b683d',
    authDomain: 'project-b683d.firebaseapp.com',
    storageBucket: 'project-b683d.firebasestorage.app',
    measurementId: 'G-J65Y8PWQKG',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCOaB0yQ49-_6k0wUxWn8hHWEZNvNbLCqs',
    appId: '1:509625779100:android:b1dec36fea37cb42853e59',
    messagingSenderId: '509625779100',
    projectId: 'project-b683d',
    storageBucket: 'project-b683d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyD-8aL49DKRcF6srVn0c7cwWJIQgtnBWDI',
    appId: '1:509625779100:ios:f1253d4b3de38ccb853e59', // This might need verification
    messagingSenderId: '509625779100',
    projectId: 'project-b683d',
    storageBucket: 'project-b683d.firebasestorage.app',
    iosBundleId: 'com.example.smartTaskManager', // This might need verification
  );
}
