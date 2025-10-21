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

import 'dart:math';

Future<int> calculateDistance(
  LatLng hiveLocation,
  LatLng userLocation,
) async {
  // Add your function code here!
  if (hiveLocation == null || userLocation == null) {
    return 0; // Return 0 if any location is null
  }

  const double earthRadius = 3958.8; // Radius of the Earth in miles
  double lat1 = hiveLocation.latitude * (pi / 180);
  double lon1 = hiveLocation.longitude * (pi / 180);
  double lat2 = userLocation.latitude * (pi / 180);
  double lon2 = userLocation.longitude * (pi / 180);

  double dlon = lon2 - lon1;
  double dlat = lat2 - lat1;

  double a = sin(dlat / 2) * sin(dlat / 2) +
      cos(lat1) * cos(lat2) * sin(dlon / 2) * sin(dlon / 2);
  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  double distance = earthRadius * c; // Distance in miles
  return distance.round(); // Return distance as an integer
}
