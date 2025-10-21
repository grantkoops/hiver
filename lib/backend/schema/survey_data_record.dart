import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SurveyDataRecord extends FirestoreRecord {
  SurveyDataRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Rating" field.
  String? _rating;
  String get rating => _rating ?? '';
  bool hasRating() => _rating != null;

  // "WhatWouldYouAdd" field.
  String? _whatWouldYouAdd;
  String get whatWouldYouAdd => _whatWouldYouAdd ?? '';
  bool hasWhatWouldYouAdd() => _whatWouldYouAdd != null;

  // "Feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  bool hasFeedback() => _feedback != null;

  // "UID" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "Email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "Location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "isAndroid" field.
  bool? _isAndroid;
  bool get isAndroid => _isAndroid ?? false;
  bool hasIsAndroid() => _isAndroid != null;

  // "isIOS" field.
  bool? _isIOS;
  bool get isIOS => _isIOS ?? false;
  bool hasIsIOS() => _isIOS != null;

  // "Date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "BusinessContactInfo" field.
  List<String>? _businessContactInfo;
  List<String> get businessContactInfo => _businessContactInfo ?? const [];
  bool hasBusinessContactInfo() => _businessContactInfo != null;

  // "EventInfo" field.
  String? _eventInfo;
  String get eventInfo => _eventInfo ?? '';
  bool hasEventInfo() => _eventInfo != null;

  void _initializeFields() {
    _rating = snapshotData['Rating'] as String?;
    _whatWouldYouAdd = snapshotData['WhatWouldYouAdd'] as String?;
    _feedback = snapshotData['Feedback'] as String?;
    _uid = snapshotData['UID'] as String?;
    _email = snapshotData['Email'] as String?;
    _location = snapshotData['Location'] as LatLng?;
    _isAndroid = snapshotData['isAndroid'] as bool?;
    _isIOS = snapshotData['isIOS'] as bool?;
    _date = snapshotData['Date'] as DateTime?;
    _businessContactInfo = getDataList(snapshotData['BusinessContactInfo']);
    _eventInfo = snapshotData['EventInfo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('survey_data');

  static Stream<SurveyDataRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SurveyDataRecord.fromSnapshot(s));

  static Future<SurveyDataRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SurveyDataRecord.fromSnapshot(s));

  static SurveyDataRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SurveyDataRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SurveyDataRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SurveyDataRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SurveyDataRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SurveyDataRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSurveyDataRecordData({
  String? rating,
  String? whatWouldYouAdd,
  String? feedback,
  String? uid,
  String? email,
  LatLng? location,
  bool? isAndroid,
  bool? isIOS,
  DateTime? date,
  String? eventInfo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Rating': rating,
      'WhatWouldYouAdd': whatWouldYouAdd,
      'Feedback': feedback,
      'UID': uid,
      'Email': email,
      'Location': location,
      'isAndroid': isAndroid,
      'isIOS': isIOS,
      'Date': date,
      'EventInfo': eventInfo,
    }.withoutNulls,
  );

  return firestoreData;
}

class SurveyDataRecordDocumentEquality implements Equality<SurveyDataRecord> {
  const SurveyDataRecordDocumentEquality();

  @override
  bool equals(SurveyDataRecord? e1, SurveyDataRecord? e2) {
    const listEquality = ListEquality();
    return e1?.rating == e2?.rating &&
        e1?.whatWouldYouAdd == e2?.whatWouldYouAdd &&
        e1?.feedback == e2?.feedback &&
        e1?.uid == e2?.uid &&
        e1?.email == e2?.email &&
        e1?.location == e2?.location &&
        e1?.isAndroid == e2?.isAndroid &&
        e1?.isIOS == e2?.isIOS &&
        e1?.date == e2?.date &&
        listEquality.equals(e1?.businessContactInfo, e2?.businessContactInfo) &&
        e1?.eventInfo == e2?.eventInfo;
  }

  @override
  int hash(SurveyDataRecord? e) => const ListEquality().hash([
        e?.rating,
        e?.whatWouldYouAdd,
        e?.feedback,
        e?.uid,
        e?.email,
        e?.location,
        e?.isAndroid,
        e?.isIOS,
        e?.date,
        e?.businessContactInfo,
        e?.eventInfo
      ]);

  @override
  bool isValidKey(Object? o) => o is SurveyDataRecord;
}
