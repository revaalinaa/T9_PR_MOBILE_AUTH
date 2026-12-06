// lib/firebase_options.dart

import 'package:firebase_core/firebase_core.dart'
    show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        throw UnsupportedError(
          'Firebase belum dikonfigurasi untuk Windows.',
        );

      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase belum dikonfigurasi untuk Linux.',
        );

      default:
        throw UnsupportedError(
          'Platform ini belum didukung.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBNqbzm1LAVuqFOuVunzAvUzNUpsIPs-GM',
    appId: '1:595999242633:web:b571c9feb158cfeba14958',
    messagingSenderId: '595999242633',
    projectId: 'mobile-2-bbbb1',
    authDomain: 'mobile-2-bbbb1.firebaseapp.com',
    storageBucket: 'mobile-2-bbbb1.firebasestorage.app',
    measurementId: 'G-CJHZW00TCQ',
  );
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyByy7xGrQd8jyiNIrfStGYGX-38STEC1W8',
    appId: '1:595999242633:android:d8e08134376cf818a14958',
    messagingSenderId: '595999242633',
    projectId: 'mobile-2-bbbb1',
    storageBucket: 'mobile-2-bbbb1.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'ISI_DARI_FIREBASE',
    appId: 'ISI_DARI_FIREBASE',
    messagingSenderId: 'ISI_DARI_FIREBASE',
    projectId: 'ISI_DARI_FIREBASE',
    storageBucket: 'ISI_DARI_FIREBASE',
    iosBundleId: 'ISI_DARI_FIREBASE',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'ISI_DARI_FIREBASE',
    appId: 'ISI_DARI_FIREBASE',
    messagingSenderId: 'ISI_DARI_FIREBASE',
    projectId: 'ISI_DARI_FIREBASE',
    storageBucket: 'ISI_DARI_FIREBASE',
    iosBundleId: 'ISI_DARI_FIREBASE',
  );
}
