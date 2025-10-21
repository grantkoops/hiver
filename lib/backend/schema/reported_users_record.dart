import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReportedUsersRecord extends FirestoreRecord {
  ReportedUsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  bool hasReason() => _reason != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "userWhoReported" field.
  DocumentReference? _userWhoReported;
  DocumentReference? get userWhoReported => _userWhoReported;
  bool hasUserWhoReported() => _userWhoReported != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _reason = snapshotData['reason'] as String?;
    _message = snapshotData['message'] as String?;
    _userWhoReported = snapshotData['userWhoReported'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reportedUsers');

  static Stream<ReportedUsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReportedUsersRecord.fromSnapshot(s));

  static Future<ReportedUsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReportedUsersRecord.fromSnapshot(s));

  static ReportedUsersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReportedUsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportedUsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportedUsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportedUsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportedUsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportedUsersRecordData({
  DocumentReference? userRef,
  String? reason,
  String? message,
  DocumentReference? userWhoReported,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'reason': reason,
      'message': message,
      'userWhoReported': userWhoReported,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportedUsersRecordDocumentEquality
    implements Equality<ReportedUsersRecord> {
  const ReportedUsersRecordDocumentEquality();

  @override
  bool equals(ReportedUsersRecord? e1, ReportedUsersRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.reason == e2?.reason &&
        e1?.message == e2?.message &&
        e1?.userWhoReported == e2?.userWhoReported;
  }

  @override
  int hash(ReportedUsersRecord? e) => const ListEquality()
      .hash([e?.userRef, e?.reason, e?.message, e?.userWhoReported]);

  @override
  bool isValidKey(Object? o) => o is ReportedUsersRecord;
}
