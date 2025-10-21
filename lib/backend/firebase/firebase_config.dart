import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAh4BWsMWyHu99LG9UDZyGikOthUxztx8M",
            authDomain: "hiver-development.firebaseapp.com",
            projectId: "hiver-development",
            storageBucket: "hiver-development.firebasestorage.app",
            messagingSenderId: "2593150476",
            appId: "1:2593150476:web:c7321a80b6294fffce4029",
            measurementId: "G-YZ8RW2JPWB"));
  } else {
    await Firebase.initializeApp();
  }
}
