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

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchMapsDirections(String address) async {
  final encodedAddress = Uri.encodeComponent(address);

  String url;

  if (Platform.isIOS) {
    // Open Apple Maps
    url = 'http://maps.apple.com/?daddr=$encodedAddress';
  } else {
    // Open Google Maps on Android
    url = 'https://www.google.com/maps/dir/?api=1&destination=$encodedAddress';
  }

  final uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw 'Could not launch map for directions.';
  }
}
