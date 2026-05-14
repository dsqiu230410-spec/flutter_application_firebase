import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD5lV1w369fVrdrF6yTL0FdvWgrjulX9Mc',
    appId: '1:881261551905:web:b3d6667ed18da8c5b75e60',
    messagingSenderId: '881261551905',
    projectId: 'flutter-application-fire-86cd3',
    authDomain: 'flutter-application-fire-86cd3.firebaseapp.com',
    databaseURL: 'https://flutter-application-fire-86cd3-default-rtdb.firebaseio.com',
    storageBucket: 'flutter-application-fire-86cd3.firebasestorage.app',
    measurementId: 'G-LPE83YH8VC',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD4355eTIEzx3odVyTa8Kuft57ZILOpbVs',
    appId: '1:881261551905:android:9e1f22fbdcd2877db75e60',
    messagingSenderId: '881261551905',
    projectId: 'flutter-application-fire-86cd3',
    databaseURL: 'https://flutter-application-fire-86cd3-default-rtdb.firebaseio.com',
    storageBucket: 'flutter-application-fire-86cd3.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCyXtXwc5XrOTX8cKCz1-uNtY-Sa04ud48',
    appId: '1:881261551905:ios:73a1c57abc59e3dbb75e60',
    messagingSenderId: '881261551905',
    projectId: 'flutter-application-fire-86cd3',
    databaseURL: 'https://flutter-application-fire-86cd3-default-rtdb.firebaseio.com',
    storageBucket: 'flutter-application-fire-86cd3.firebasestorage.app',
    iosBundleId: 'com.example.flutterApplicationFirebase',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCyXtXwc5XrOTX8cKCz1-uNtY-Sa04ud48',
    appId: '1:881261551905:ios:73a1c57abc59e3dbb75e60',
    messagingSenderId: '881261551905',
    projectId: 'flutter-application-fire-86cd3',
    databaseURL: 'https://flutter-application-fire-86cd3-default-rtdb.firebaseio.com',
    storageBucket: 'flutter-application-fire-86cd3.firebasestorage.app',
    iosBundleId: 'com.example.flutterApplicationFirebase',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyD5lV1w369fVrdrF6yTL0FdvWgrjulX9Mc',
    appId: '1:881261551905:web:2eeaeee0ca1f9e72b75e60',
    messagingSenderId: '881261551905',
    projectId: 'flutter-application-fire-86cd3',
    authDomain: 'flutter-application-fire-86cd3.firebaseapp.com',
    databaseURL: 'https://flutter-application-fire-86cd3-default-rtdb.firebaseio.com',
    storageBucket: 'flutter-application-fire-86cd3.firebasestorage.app',
    measurementId: 'G-LG02K70Y79',
  );

}