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

// This Custom Action will:
// - Keep line breaks (\n)
// - Trim spaces at line starts/ends
// - Collapse multiple spaces/tabs inside each line to a single space
// - Trim leading/trailing whitespace for the whole text
// - If nothing changed, return the original text

Future<String> checkSpace(String? messageText) async {
  final original = messageText ?? '';

  // Normalize line endings to \n for consistent processing
  final norm = original.replaceAll('\r\n', '\n').replaceAll('\r', '\n');

  // Clean each line: collapse spaces/tabs and trim
  String cleaned = norm
      .split('\n')
      .map((line) => line.replaceAll(RegExp(r'[ \t]+'), ' ').trim())
      .join('\n');

  // Collapse runs of 3+ blank lines down to a single blank line
  // cleaned = cleaned.replaceAll(RegExp(r'\n{3,}'), '\n\n');

  // Trim the whole text
  cleaned = cleaned.trim();

  // Return original if no change was needed
  return cleaned == original ? original : cleaned;
}
