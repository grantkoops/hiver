// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// reauthenticate user with given password and global email, return true if success
import 'package:firebase_auth/firebase_auth.dart';

Future<bool> reauthenticateUser(String? password) async {
  try {
    // Get the current user
    User? currentUser = FirebaseAuth.instance.currentUser;

    // Check if user is logged in and password is provided
    if (currentUser == null || password == null || password.isEmpty) {
      return false;
    }

    // Get the user's email
    String? email = currentUser.email;
    if (email == null || email.isEmpty) {
      return false;
    }

    // Create credential with email and password
    AuthCredential credential = EmailAuthProvider.credential(
      email: email,
      password: password,
    );

    // Attempt to reauthenticate
    await currentUser.reauthenticateWithCredential(credential);

    return true;
  } catch (e) {
    // Reauthentication failed
    return false;
  }
}
