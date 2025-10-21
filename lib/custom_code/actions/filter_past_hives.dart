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

import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<DocumentReference>> filterPastHives(
  List<DocumentReference> notificationList,
  DateTime currentTime,
  DocumentReference currentUserId,
) async {
  // Creates an empty list to hold all the notifications that meet the filter condition
  final filtered = <DocumentReference>[];

  // Loop Through Each Notification Reference
  for (final notifRef in notificationList) {
    if (notifRef is! DocumentReference) continue;

    // Load Notification Document
    final notifSnap = await notifRef.get();
    if (!notifSnap.exists) continue; // Skips if the document doesn't exist

    // Extract hiveRef from Notification
    final notifData = notifSnap.data() as Map<String, dynamic>;
    final hiveRef = notifData['hiveRef'] as DocumentReference?;

    // If the hiveRef exists, it fetches the Hive document and loads its data
    if (hiveRef == null) continue;

    final hiveSnap = await hiveRef.get();
    if (!hiveSnap.exists) continue;

    final hiveData = hiveSnap.data() as Map<String, dynamic>;

    // Extract Fields from Hive Document
    final Timestamp? endTimestamp = hiveData['endDateTime'];
    final List<dynamic>? rsvpList = hiveData['usersThatRSVP'];

    // Skips the document if endDateTime or usersThatRSVP is missing
    if (endTimestamp == null || rsvpList == null) continue;

    // Converts endTimestamp to a Dart DateTime
    final endDate = endTimestamp.toDate();

    // If:
    //    The Hive has already ended (endDate < now)
    //    The user is in the usersThatRSVP list
    // Then add this notification to the final filtered list
    if (endDate.isBefore(currentTime) && rsvpList.contains(currentUserId)) {
      filtered.add(notifRef);
    }
  }

  return filtered;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
