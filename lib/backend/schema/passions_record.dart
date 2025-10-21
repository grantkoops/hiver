import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PassionsRecord extends FirestoreRecord {
  PassionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "passionImage" field.
  String? _passionImage;
  String get passionImage => _passionImage ?? '';
  bool hasPassionImage() => _passionImage != null;

  // "passionName" field.
  String? _passionName;
  String get passionName => _passionName ?? '';
  bool hasPassionName() => _passionName != null;

  void _initializeFields() {
    _userRef = snapshotData['userRef'] as DocumentReference?;
    _passionImage = snapshotData['passionImage'] as String?;
    _passionName = snapshotData['passionName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('passions');

  static Stream<PassionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PassionsRecord.fromSnapshot(s));

  static Future<PassionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PassionsRecord.fromSnapshot(s));

  static PassionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PassionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PassionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PassionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PassionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PassionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPassionsRecordData({
  DocumentReference? userRef,
  String? passionImage,
  String? passionName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userRef': userRef,
      'passionImage': passionImage,
      'passionName': passionName,
    }.withoutNulls,
  );

  return firestoreData;
}

class PassionsRecordDocumentEquality implements Equality<PassionsRecord> {
  const PassionsRecordDocumentEquality();

  @override
  bool equals(PassionsRecord? e1, PassionsRecord? e2) {
    return e1?.userRef == e2?.userRef &&
        e1?.passionImage == e2?.passionImage &&
        e1?.passionName == e2?.passionName;
  }

  @override
  int hash(PassionsRecord? e) =>
      const ListEquality().hash([e?.userRef, e?.passionImage, e?.passionName]);

  @override
  bool isValidKey(Object? o) => o is PassionsRecord;
}
