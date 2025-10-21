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

Future<List<HivesRecord>> getHivesInDonutArea(
  LatLng userLocation,
  double outerRadius,
  List<DocumentReference> hivesToExclude,
) async {
  try {
    final geo = GeoFlutterFire();
    final collectionReference = FirebaseFirestore.instance
        .collection('hives')
        .where('geohash', isGreaterThan: '')
        .where('endDate', isGreaterThanOrEqualTo: Timestamp.now())
        .where('private', isEqualTo: false);

    // Create GeoFirePoint from user location
    GeoFirePoint center = geo.point(
        latitude: userLocation.latitude, longitude: userLocation.longitude);

    // Query for hives within the outer radius
    Stream<List<DocumentSnapshot>> stream =
        geo.collection(collectionRef: collectionReference).within(
              center: center,
              radius: outerRadius,
              field: 'point',
              strictMode: true,
            );

    final outerDocs = await stream.first;
    print('Num Outer Docs:${outerDocs.length}');
    final allHives =
        outerDocs.map((doc) => HivesRecord.fromSnapshot(doc)).toList();

    // Build a set of excluded hive document IDs
    final excludedIds = hivesToExclude.map((ref) => ref.id).toSet();

    // Filter out excluded hives
    final donutHives = allHives
        .where((hive) => !excludedIds.contains(hive.reference.id))
        .toList();

    return donutHives;
  } catch (e) {
    debugPrint('Error in getHivesInDonutArea: $e');
    return [];
  }
}
