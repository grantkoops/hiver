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

import 'package:geoflutterfire2/geoflutterfire2.dart';

Future<List<HivesRecord>> getHivesInRadius(
  LatLng userLocation,
  double radius,
) async {
  try {
    final geo = GeoFlutterFire();
    final collectionReference = FirebaseFirestore.instance
        .collection('hives')
        .where('geohash', isGreaterThan: '')
        .where('endDateTime', isGreaterThanOrEqualTo: Timestamp.now())
        .where('private', isEqualTo: false);

    // Create a GeoFirePoint from the user's location
    GeoFirePoint center = geo.point(
        latitude: userLocation.latitude, longitude: userLocation.longitude);
    // Query for hives within the specified radius
    List<DocumentSnapshot> hivesList = await geo
        .collection(collectionRef: collectionReference)
        .within(
          center: center,
          radius: radius,
          field: 'point',
          strictMode: true,
        )
        .first;

    print(
        'Center: ${center.latitude}, ${center.longitude}, Hash: ${center.hash}');
    print('Query Radius: $radius km');
    print('Hive Count: ${hivesList.length}');

    return hivesList.map((doc) => HivesRecord.fromSnapshot(doc)).toList();
  } catch (e) {
    debugPrint('Error in getHivesInRadius: $e');
    return [];
  }
}
