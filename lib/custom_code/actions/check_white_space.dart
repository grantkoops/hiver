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

Future<String> checkWhiteSpace(String? messageText) async {
  // take the message and checks if it is only whitespaces.
  //if it is then returns a single space,
  //otherwise returns the original message
  if (messageText == null || messageText.trim().isEmpty) {
    return " ";
  } else {
    return messageText;
  }
}
