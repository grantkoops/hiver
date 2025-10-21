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

Future<List<DocumentReference>> filterAcceptedHives(
  List<DocumentReference> notificationList,
  DateTime currentTime,
  DocumentReference currentUserId,
) async {
  final filtered = <DocumentReference>[];

  for (final notifRef in notificationList) {
    if (notifRef is! DocumentReference) continue;

    final notifSnap = await notifRef.get();
    if (!notifSnap.exists) continue;

    final notifData = notifSnap.data() as Map<String, dynamic>;
    final acceptanceStatus = notifData['acceptanceStatus'];
    final hiveRef = notifData['hiveRef'] as DocumentReference?;

    if (hiveRef == null || acceptanceStatus != "Seen") continue;

    final hiveSnap = await hiveRef.get();
    if (!hiveSnap.exists) continue;

    final hiveData = hiveSnap.data() as Map<String, dynamic>;
    final Timestamp? endTimestamp = hiveData['endDateTime'];
    final List<dynamic>? rsvpList = hiveData['usersThatRSVP'];

    if (endTimestamp == null || rsvpList == null) continue;

    final endDate = endTimestamp.toDate();

    if (endDate.isAfter(currentTime) && rsvpList.contains(currentUserId)) {
      filtered.add(notifRef);
    }
  }

  return filtered;
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
