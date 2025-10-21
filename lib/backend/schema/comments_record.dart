import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CommentsRecord extends FirestoreRecord {
  CommentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "commenterRef" field.
  DocumentReference? _commenterRef;
  DocumentReference? get commenterRef => _commenterRef;
  bool hasCommenterRef() => _commenterRef != null;

  // "commentTxt" field.
  String? _commentTxt;
  String get commentTxt => _commentTxt ?? '';
  bool hasCommentTxt() => _commentTxt != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "buzzRef" field.
  DocumentReference? _buzzRef;
  DocumentReference? get buzzRef => _buzzRef;
  bool hasBuzzRef() => _buzzRef != null;

  void _initializeFields() {
    _commenterRef = snapshotData['commenterRef'] as DocumentReference?;
    _commentTxt = snapshotData['commentTxt'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _buzzRef = snapshotData['buzzRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('comments');

  static Stream<CommentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CommentsRecord.fromSnapshot(s));

  static Future<CommentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CommentsRecord.fromSnapshot(s));

  static CommentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CommentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CommentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CommentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CommentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CommentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCommentsRecordData({
  DocumentReference? commenterRef,
  String? commentTxt,
  DateTime? createdAt,
  DocumentReference? buzzRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'commenterRef': commenterRef,
      'commentTxt': commentTxt,
      'createdAt': createdAt,
      'buzzRef': buzzRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class CommentsRecordDocumentEquality implements Equality<CommentsRecord> {
  const CommentsRecordDocumentEquality();

  @override
  bool equals(CommentsRecord? e1, CommentsRecord? e2) {
    return e1?.commenterRef == e2?.commenterRef &&
        e1?.commentTxt == e2?.commentTxt &&
        e1?.createdAt == e2?.createdAt &&
        e1?.buzzRef == e2?.buzzRef;
  }

  @override
  int hash(CommentsRecord? e) => const ListEquality()
      .hash([e?.commenterRef, e?.commentTxt, e?.createdAt, e?.buzzRef]);

  @override
  bool isValidKey(Object? o) => o is CommentsRecord;
}
