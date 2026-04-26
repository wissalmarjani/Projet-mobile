// File generated manually for your Firebase project.
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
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
          'DefaultFirebaseOptions have not been configured for Linux. '
          'You can configure this manually if needed.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Web configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDeLMgl7nx72OI_56DUQftTrwcWt-BVMnY',
    appId: '1:313228560981:web:41876895671af0259b62dc',
    messagingSenderId: '313228560981',
    projectId: 'projetcontrole',
    authDomain: 'projetcontrole.firebaseapp.com',
    storageBucket: 'projetcontrole.firebasestorage.app',
    measurementId: 'G-8G3E2DBQQ1',
  );

  // Android configuration
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDeLMgl7nx72OI_56DUQftTrwcWt-BVMnY',
    appId: '1:313228560981:android:41876895671af0259b62dc',
    messagingSenderId: '313228560981',
    projectId: 'projetcontrole',
    storageBucket: 'projetcontrole.firebasestorage.app',
  );

  // iOS configuration
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDeLMgl7nx72OI_56DUQftTrwcWt-BVMnY',
    appId: '1:313228560981:ios:41876895671af0259b62dc',
    messagingSenderId: '313228560981',
    projectId: 'projetcontrole',
    storageBucket: 'projetcontrole.firebasestorage.app',
    iosBundleId: 'com.example.projetControle',
  );

  // macOS configuration (identique à iOS)
  static const FirebaseOptions macos = ios;

  // Windows configuration (identique à Web)
  static const FirebaseOptions windows = web;
}
