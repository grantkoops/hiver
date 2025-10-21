import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HivesRecord extends FirestoreRecord {
  HivesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "post_title" field.
  String? _postTitle;
  String get postTitle => _postTitle ?? '';
  bool hasPostTitle() => _postTitle != null;

  // "post_description" field.
  String? _postDescription;
  String get postDescription => _postDescription ?? '';
  bool hasPostDescription() => _postDescription != null;

  // "post_user" field.
  DocumentReference? _postUser;
  DocumentReference? get postUser => _postUser;
  bool hasPostUser() => _postUser != null;

  // "time_posted" field.
  DateTime? _timePosted;
  DateTime? get timePosted => _timePosted;
  bool hasTimePosted() => _timePosted != null;

  // "likes" field.
  List<DocumentReference>? _likes;
  List<DocumentReference> get likes => _likes ?? const [];
  bool hasLikes() => _likes != null;

  // "post_photos" field.
  List<String>? _postPhotos;
  List<String> get postPhotos => _postPhotos ?? const [];
  bool hasPostPhotos() => _postPhotos != null;

  // "usersThatRSVP" field.
  List<DocumentReference>? _usersThatRSVP;
  List<DocumentReference> get usersThatRSVP => _usersThatRSVP ?? const [];
  bool hasUsersThatRSVP() => _usersThatRSVP != null;

  // "visibility" field.
  String? _visibility;
  String get visibility => _visibility ?? '';
  bool hasVisibility() => _visibility != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "private" field.
  bool? _private;
  bool get private => _private ?? false;
  bool hasPrivate() => _private != null;

  // "formattedAddress" field.
  String? _formattedAddress;
  String get formattedAddress => _formattedAddress ?? '';
  bool hasFormattedAddress() => _formattedAddress != null;

  // "customLocation" field.
  String? _customLocation;
  String get customLocation => _customLocation ?? '';
  bool hasCustomLocation() => _customLocation != null;

  // "isProtected" field.
  bool? _isProtected;
  bool get isProtected => _isProtected ?? false;
  bool hasIsProtected() => _isProtected != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  bool hasState() => _state != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  bool hasCity() => _city != null;

  // "isCustomName" field.
  bool? _isCustomName;
  bool get isCustomName => _isCustomName ?? false;
  bool hasIsCustomName() => _isCustomName != null;

  // "privateList" field.
  List<DocumentReference>? _privateList;
  List<DocumentReference> get privateList => _privateList ?? const [];
  bool hasPrivateList() => _privateList != null;

  // "durationHour" field.
  String? _durationHour;
  String get durationHour => _durationHour ?? '';
  bool hasDurationHour() => _durationHour != null;

  // "durationMinute" field.
  String? _durationMinute;
  String get durationMinute => _durationMinute ?? '';
  bool hasDurationMinute() => _durationMinute != null;

  // "hiveType" field.
  String? _hiveType;
  String get hiveType => _hiveType ?? '';
  bool hasHiveType() => _hiveType != null;

  // "isMultiDay" field.
  bool? _isMultiDay;
  bool get isMultiDay => _isMultiDay ?? false;
  bool hasIsMultiDay() => _isMultiDay != null;

  // "hostName" field.
  String? _hostName;
  String get hostName => _hostName ?? '';
  bool hasHostName() => _hostName != null;

  // "numberAttendees" field.
  int? _numberAttendees;
  int get numberAttendees => _numberAttendees ?? 0;
  bool hasNumberAttendees() => _numberAttendees != null;

  // "hiveSize" field.
  String? _hiveSize;
  String get hiveSize => _hiveSize ?? '';
  bool hasHiveSize() => _hiveSize != null;

  // "geohash" field.
  String? _geohash;
  String get geohash => _geohash ?? '';
  bool hasGeohash() => _geohash != null;

  // "point" field.
  LocationDataStruct? _point;
  LocationDataStruct get point => _point ?? LocationDataStruct();
  bool hasPoint() => _point != null;

  // "linkInfo" field.
  List<String>? _linkInfo;
  List<String> get linkInfo => _linkInfo ?? const [];
  bool hasLinkInfo() => _linkInfo != null;

  // "isRecurring" field.
  bool? _isRecurring;
  bool get isRecurring => _isRecurring ?? false;
  bool hasIsRecurring() => _isRecurring != null;

  // "recurrenceInfo" field.
  RecurrenceInfoStruct? _recurrenceInfo;
  RecurrenceInfoStruct get recurrenceInfo =>
      _recurrenceInfo ?? RecurrenceInfoStruct();
  bool hasRecurrenceInfo() => _recurrenceInfo != null;

  // "createdFrom" field.
  String? _createdFrom;
  String get createdFrom => _createdFrom ?? '';
  bool hasCreatedFrom() => _createdFrom != null;

  // "startDateTime" field.
  DateTime? _startDateTime;
  DateTime? get startDateTime => _startDateTime;
  bool hasStartDateTime() => _startDateTime != null;

  // "endDateTime" field.
  DateTime? _endDateTime;
  DateTime? get endDateTime => _endDateTime;
  bool hasEndDateTime() => _endDateTime != null;

  // "createdInGroupChat" field.
  bool? _createdInGroupChat;
  bool get createdInGroupChat => _createdInGroupChat ?? false;
  bool hasCreatedInGroupChat() => _createdInGroupChat != null;

  // "groupRefs" field.
  List<DocumentReference>? _groupRefs;
  List<DocumentReference> get groupRefs => _groupRefs ?? const [];
  bool hasGroupRefs() => _groupRefs != null;

  void _initializeFields() {
    _postTitle = snapshotData['post_title'] as String?;
    _postDescription = snapshotData['post_description'] as String?;
    _postUser = snapshotData['post_user'] as DocumentReference?;
    _timePosted = snapshotData['time_posted'] as DateTime?;
    _likes = getDataList(snapshotData['likes']);
    _postPhotos = getDataList(snapshotData['post_photos']);
    _usersThatRSVP = getDataList(snapshotData['usersThatRSVP']);
    _visibility = snapshotData['visibility'] as String?;
    _location = snapshotData['location'] as LatLng?;
    _private = snapshotData['private'] as bool?;
    _formattedAddress = snapshotData['formattedAddress'] as String?;
    _customLocation = snapshotData['customLocation'] as String?;
    _isProtected = snapshotData['isProtected'] as bool?;
    _state = snapshotData['state'] as String?;
    _city = snapshotData['city'] as String?;
    _isCustomName = snapshotData['isCustomName'] as bool?;
    _privateList = getDataList(snapshotData['privateList']);
    _durationHour = snapshotData['durationHour'] as String?;
    _durationMinute = snapshotData['durationMinute'] as String?;
    _hiveType = snapshotData['hiveType'] as String?;
    _isMultiDay = snapshotData['isMultiDay'] as bool?;
    _hostName = snapshotData['hostName'] as String?;
    _numberAttendees = castToType<int>(snapshotData['numberAttendees']);
    _hiveSize = snapshotData['hiveSize'] as String?;
    _geohash = snapshotData['geohash'] as String?;
    _point = snapshotData['point'] is LocationDataStruct
        ? snapshotData['point']
        : LocationDataStruct.maybeFromMap(snapshotData['point']);
    _linkInfo = getDataList(snapshotData['linkInfo']);
    _isRecurring = snapshotData['isRecurring'] as bool?;
    _recurrenceInfo = snapshotData['recurrenceInfo'] is RecurrenceInfoStruct
        ? snapshotData['recurrenceInfo']
        : RecurrenceInfoStruct.maybeFromMap(snapshotData['recurrenceInfo']);
    _createdFrom = snapshotData['createdFrom'] as String?;
    _startDateTime = snapshotData['startDateTime'] as DateTime?;
    _endDateTime = snapshotData['endDateTime'] as DateTime?;
    _createdInGroupChat = snapshotData['createdInGroupChat'] as bool?;
    _groupRefs = getDataList(snapshotData['groupRefs']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('hives');

  static Stream<HivesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HivesRecord.fromSnapshot(s));

  static Future<HivesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HivesRecord.fromSnapshot(s));

  static HivesRecord fromSnapshot(DocumentSnapshot snapshot) => HivesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HivesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HivesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HivesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HivesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHivesRecordData({
  String? postTitle,
  String? postDescription,
  DocumentReference? postUser,
  DateTime? timePosted,
  String? visibility,
  LatLng? location,
  bool? private,
  String? formattedAddress,
  String? customLocation,
  bool? isProtected,
  String? state,
  String? city,
  bool? isCustomName,
  String? durationHour,
  String? durationMinute,
  String? hiveType,
  bool? isMultiDay,
  String? hostName,
  int? numberAttendees,
  String? hiveSize,
  String? geohash,
  LocationDataStruct? point,
  bool? isRecurring,
  RecurrenceInfoStruct? recurrenceInfo,
  String? createdFrom,
  DateTime? startDateTime,
  DateTime? endDateTime,
  bool? createdInGroupChat,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'post_title': postTitle,
      'post_description': postDescription,
      'post_user': postUser,
      'time_posted': timePosted,
      'visibility': visibility,
      'location': location,
      'private': private,
      'formattedAddress': formattedAddress,
      'customLocation': customLocation,
      'isProtected': isProtected,
      'state': state,
      'city': city,
      'isCustomName': isCustomName,
      'durationHour': durationHour,
      'durationMinute': durationMinute,
      'hiveType': hiveType,
      'isMultiDay': isMultiDay,
      'hostName': hostName,
      'numberAttendees': numberAttendees,
      'hiveSize': hiveSize,
      'geohash': geohash,
      'point': LocationDataStruct().toMap(),
      'isRecurring': isRecurring,
      'recurrenceInfo': RecurrenceInfoStruct().toMap(),
      'createdFrom': createdFrom,
      'startDateTime': startDateTime,
      'endDateTime': endDateTime,
      'createdInGroupChat': createdInGroupChat,
    }.withoutNulls,
  );

  // Handle nested data for "point" field.
  addLocationDataStructData(firestoreData, point, 'point');

  // Handle nested data for "recurrenceInfo" field.
  addRecurrenceInfoStructData(firestoreData, recurrenceInfo, 'recurrenceInfo');

  return firestoreData;
}

class HivesRecordDocumentEquality implements Equality<HivesRecord> {
  const HivesRecordDocumentEquality();

  @override
  bool equals(HivesRecord? e1, HivesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.postTitle == e2?.postTitle &&
        e1?.postDescription == e2?.postDescription &&
        e1?.postUser == e2?.postUser &&
        e1?.timePosted == e2?.timePosted &&
        listEquality.equals(e1?.likes, e2?.likes) &&
        listEquality.equals(e1?.postPhotos, e2?.postPhotos) &&
        listEquality.equals(e1?.usersThatRSVP, e2?.usersThatRSVP) &&
        e1?.visibility == e2?.visibility &&
        e1?.location == e2?.location &&
        e1?.private == e2?.private &&
        e1?.formattedAddress == e2?.formattedAddress &&
        e1?.customLocation == e2?.customLocation &&
        e1?.isProtected == e2?.isProtected &&
        e1?.state == e2?.state &&
        e1?.city == e2?.city &&
        e1?.isCustomName == e2?.isCustomName &&
        listEquality.equals(e1?.privateList, e2?.privateList) &&
        e1?.durationHour == e2?.durationHour &&
        e1?.durationMinute == e2?.durationMinute &&
        e1?.hiveType == e2?.hiveType &&
        e1?.isMultiDay == e2?.isMultiDay &&
        e1?.hostName == e2?.hostName &&
        e1?.numberAttendees == e2?.numberAttendees &&
        e1?.hiveSize == e2?.hiveSize &&
        e1?.geohash == e2?.geohash &&
        e1?.point == e2?.point &&
        listEquality.equals(e1?.linkInfo, e2?.linkInfo) &&
        e1?.isRecurring == e2?.isRecurring &&
        e1?.recurrenceInfo == e2?.recurrenceInfo &&
        e1?.createdFrom == e2?.createdFrom &&
        e1?.startDateTime == e2?.startDateTime &&
        e1?.endDateTime == e2?.endDateTime &&
        e1?.createdInGroupChat == e2?.createdInGroupChat &&
        listEquality.equals(e1?.groupRefs, e2?.groupRefs);
  }

  @override
  int hash(HivesRecord? e) => const ListEquality().hash([
        e?.postTitle,
        e?.postDescription,
        e?.postUser,
        e?.timePosted,
        e?.likes,
        e?.postPhotos,
        e?.usersThatRSVP,
        e?.visibility,
        e?.location,
        e?.private,
        e?.formattedAddress,
        e?.customLocation,
        e?.isProtected,
        e?.state,
        e?.city,
        e?.isCustomName,
        e?.privateList,
        e?.durationHour,
        e?.durationMinute,
        e?.hiveType,
        e?.isMultiDay,
        e?.hostName,
        e?.numberAttendees,
        e?.hiveSize,
        e?.geohash,
        e?.point,
        e?.linkInfo,
        e?.isRecurring,
        e?.recurrenceInfo,
        e?.createdFrom,
        e?.startDateTime,
        e?.endDateTime,
        e?.createdInGroupChat,
        e?.groupRefs
      ]);

  @override
  bool isValidKey(Object? o) => o is HivesRecord;
}
