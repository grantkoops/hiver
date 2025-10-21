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

/// Set your action name, define your arguments and return parameter, and then
/// add the boilerplate code using the green button on the right!
Future<String?> validateAndSanitizeLink(String? inputUrl) async {
  if (inputUrl == null || inputUrl.trim().isEmpty) {
    return null; // No input provided
  }

  // Trim and normalize
  String sanitizedUrl = inputUrl.trim();

  //Add https:// if no scheme is present
  if (!sanitizedUrl.startsWith(RegExp(r'https?://'))) {
    sanitizedUrl = 'https://$sanitizedUrl';
  }

  //Parse and validate URL
  Uri? parsedUri;
  try {
    parsedUri = Uri.parse(sanitizedUrl);
  } catch (e) {
    return null; // Malformed URL
  }

  // Allow only http/https
  final allowedSchemes = ['http', 'https'];
  if (!allowedSchemes.contains(parsedUri.scheme.toLowerCase())) {
    return null; // Unsafe scheme
  }

  // Passed all checks
  return sanitizedUrl;
}
