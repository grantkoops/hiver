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

//
import 'package:contacts_service_plus/contacts_service_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<bool> syncContacts(String userId) async {
  if (!await Permission.contacts.request().isGranted) {
    if (await Permission.contacts.isPermanentlyDenied) {
      openAppSettings();
    }
    return false;
  }

  try {
    final contacts = await ContactsService.getContacts();

    final firestore = FirebaseFirestore.instance;
    final contactsRef =
        firestore.collection('users').doc(userId).collection('contacts');

    // Step 1: Get current Firestore contacts
    final firestoreContactsSnap = await contactsRef.get();
    final Map<String, String> firestorePhonesToDocId = {}; // phone -> docId

    for (final doc in firestoreContactsSnap.docs) {
      final phone = doc.data()['phone'] ?? '';
      if (phone is String && phone.trim().isNotEmpty) {
        firestorePhonesToDocId[phone.trim()] = doc.id;
      }
    }

    // Step 2: Process current device contacts
    Set<String> currentDevicePhones = {};
    WriteBatch batch = firestore.batch();

    for (final contact in contacts) {
      final phone = contact.phones?.isNotEmpty == true
          ? contact.phones!.first.value?.trim()
          : null;

      if (phone != null && phone.isNotEmpty) {
        currentDevicePhones.add(phone);

        if (firestorePhonesToDocId.containsKey(phone)) {
          // Update existing contact if needed
          final docId = firestorePhonesToDocId[phone]!;
          batch.update(contactsRef.doc(docId), {
            'name': contact.displayName,
            'phone': phone,
          });
        } else {
          // Add new contact
          final newDoc = contactsRef.doc();
          batch.set(newDoc, {
            'name': contact.displayName,
            'phone': phone,
          });
        }
      }
    }

    // Step 3: Delete contacts not on device anymore
    for (final entry in firestorePhonesToDocId.entries) {
      if (!currentDevicePhones.contains(entry.key)) {
        batch.delete(contactsRef.doc(entry.value));
      }
    }

    // Commit batch
    await batch.commit();
    return true;
  } catch (e) {
    print('Error syncing contacts: $e');
    return false;
  }
}
