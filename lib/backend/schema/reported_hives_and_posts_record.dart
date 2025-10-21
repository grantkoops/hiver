import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReportedHivesAndPostsRecord extends FirestoreRecord {
  ReportedHivesAndPostsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "hiveReference" field.
  DocumentReference? _hiveReference;
  DocumentReference? get hiveReference => _hiveReference;
  bool hasHiveReference() => _hiveReference != null;

  // "isHive" field.
  bool? _isHive;
  bool get isHive => _isHive ?? false;
  bool hasIsHive() => _isHive != null;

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

  // "userWhoPosted" field.
  DocumentReference? _userWhoPosted;
  DocumentReference? get userWhoPosted => _userWhoPosted;
  bool hasUserWhoPosted() => _userWhoPosted != null;

  // "buzzReference" field.
  DocumentReference? _buzzReference;
  DocumentReference? get buzzReference => _buzzReference;
  bool hasBuzzReference() => _buzzReference != null;

  // "isBuzz" field.
  bool? _isBuzz;
  bool get isBuzz => _isBuzz ?? false;
  bool hasIsBuzz() => _isBuzz != null;

  void _initializeFields() {
    _hiveReference = snapshotData['hiveReference'] as DocumentReference?;
    _isHive = snapshotData['isHive'] as bool?;
    _reason = snapshotData['reason'] as String?;
    _message = snapshotData['message'] as String?;
    _userWhoReported = snapshotData['userWhoReported'] as DocumentReference?;
    _userWhoPosted = snapshotData['userWhoPosted'] as DocumentReference?;
    _buzzReference = snapshotData['buzzReference'] as DocumentReference?;
    _isBuzz = snapshotData['isBuzz'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reportedHivesAndPosts');

  static Stream<ReportedHivesAndPostsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => ReportedHivesAndPostsRecord.fromSnapshot(s));

  static Future<ReportedHivesAndPostsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ReportedHivesAndPostsRecord.fromSnapshot(s));

  static ReportedHivesAndPostsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReportedHivesAndPostsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportedHivesAndPostsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportedHivesAndPostsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportedHivesAndPostsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportedHivesAndPostsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportedHivesAndPostsRecordData({
  DocumentReference? hiveReference,
  bool? isHive,
  String? reason,
  String? message,
  DocumentReference? userWhoReported,
  DocumentReference? userWhoPosted,
  DocumentReference? buzzReference,
  bool? isBuzz,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'hiveReference': hiveReference,
      'isHive': isHive,
      'reason': reason,
      'message': message,
      'userWhoReported': userWhoReported,
      'userWhoPosted': userWhoPosted,
      'buzzReference': buzzReference,
      'isBuzz': isBuzz,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportedHivesAndPostsRecordDocumentEquality
    implements Equality<ReportedHivesAndPostsRecord> {
  const ReportedHivesAndPostsRecordDocumentEquality();

  @override
  bool equals(
      ReportedHivesAndPostsRecord? e1, ReportedHivesAndPostsRecord? e2) {
    return e1?.hiveReference == e2?.hiveReference &&
        e1?.isHive == e2?.isHive &&
        e1?.reason == e2?.reason &&
        e1?.message == e2?.message &&
        e1?.userWhoReported == e2?.userWhoReported &&
        e1?.userWhoPosted == e2?.userWhoPosted &&
        e1?.buzzReference == e2?.buzzReference &&
        e1?.isBuzz == e2?.isBuzz;
  }

  @override
  int hash(ReportedHivesAndPostsRecord? e) => const ListEquality().hash([
        e?.hiveReference,
        e?.isHive,
        e?.reason,
        e?.message,
        e?.userWhoReported,
        e?.userWhoPosted,
        e?.buzzReference,
        e?.isBuzz
      ]);

  @override
  bool isValidKey(Object? o) => o is ReportedHivesAndPostsRecord;
}
