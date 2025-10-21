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

Future removeInvalidConnections(
  List<DocumentReference> authUserConnections,
  DocumentReference authUserReference,
) async {
  // function takes a list of document references and and a user reference. it loops through the list and queries the connections (list of document references) and checks is the user reference is inside, if so, it removes the reference
  for (final connection in authUserConnections) {
    try {
      final snapshot = await connection.get();

      if (!snapshot.exists) {
        continue;
      }

      final data = snapshot.data() as Map<String, dynamic>;
      final List<dynamic> connectionsListRaw = data['connections'] ?? [];

      final List<DocumentReference> connectionsList =
          connectionsListRaw.whereType<DocumentReference>().toList();

      if (connectionsList.contains(authUserReference)) {
        connectionsList.remove(authUserReference);

        await connection.update({
          'connections': connectionsList,
        });
      }
    } catch (e) {
      print("Error processing connection ${connection.path}: $e");
    }
  }
}
