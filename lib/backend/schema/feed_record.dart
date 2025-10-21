import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeedRecord extends FirestoreRecord {
  FeedRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "creatorRef" field.
  DocumentReference? _creatorRef;
  DocumentReference? get creatorRef => _creatorRef;
  bool hasCreatorRef() => _creatorRef != null;

  // "creatorName" field.
  String? _creatorName;
  String get creatorName => _creatorName ?? '';
  bool hasCreatorName() => _creatorName != null;

  // "buzzDesc" field.
  String? _buzzDesc;
  String get buzzDesc => _buzzDesc ?? '';
  bool hasBuzzDesc() => _buzzDesc != null;

  // "photos" field.
  List<String>? _photos;
  List<String> get photos => _photos ?? const [];
  bool hasPhotos() => _photos != null;

  // "location" field.
  LatLng? _location;
  LatLng? get location => _location;
  bool hasLocation() => _location != null;

  // "customLocation" field.
  String? _customLocation;
  String get customLocation => _customLocation ?? '';
  bool hasCustomLocation() => _customLocation != null;

  // "dateTime" field.
  DateTime? _dateTime;
  DateTime? get dateTime => _dateTime;
  bool hasDateTime() => _dateTime != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "visibility" field.
  String? _visibility;
  String get visibility => _visibility ?? '';
  bool hasVisibility() => _visibility != null;

  // "invitedUsers" field.
  List<DocumentReference>? _invitedUsers;
  List<DocumentReference> get invitedUsers => _invitedUsers ?? const [];
  bool hasInvitedUsers() => _invitedUsers != null;

  // "hiveRef" field.
  DocumentReference? _hiveRef;
  DocumentReference? get hiveRef => _hiveRef;
  bool hasHiveRef() => _hiveRef != null;

  // "expiresAt" field.
  DateTime? _expiresAt;
  DateTime? get expiresAt => _expiresAt;
  bool hasExpiresAt() => _expiresAt != null;

  // "isRepost" field.
  bool? _isRepost;
  bool get isRepost => _isRepost ?? false;
  bool hasIsRepost() => _isRepost != null;

  // "isPrivate" field.
  bool? _isPrivate;
  bool get isPrivate => _isPrivate ?? false;
  bool hasIsPrivate() => _isPrivate != null;

  // "isPublic" field.
  bool? _isPublic;
  bool get isPublic => _isPublic ?? false;
  bool hasIsPublic() => _isPublic != null;

  // "hivePostTitle" field.
  String? _hivePostTitle;
  String get hivePostTitle => _hivePostTitle ?? '';
  bool hasHivePostTitle() => _hivePostTitle != null;

  // "mapLocationName" field.
  String? _mapLocationName;
  String get mapLocationName => _mapLocationName ?? '';
  bool hasMapLocationName() => _mapLocationName != null;

  // "numComments" field.
  int? _numComments;
  int get numComments => _numComments ?? 0;
  bool hasNumComments() => _numComments != null;

  // "createdInGroupChat" field.
  bool? _createdInGroupChat;
  bool get createdInGroupChat => _createdInGroupChat ?? false;
  bool hasCreatedInGroupChat() => _createdInGroupChat != null;

  // "groupRefs" field.
  List<DocumentReference>? _groupRefs;
  List<DocumentReference> get groupRefs => _groupRefs ?? const [];
  bool hasGroupRefs() => _groupRefs != null;

  void _initializeFields() {
    _creatorRef = snapshotData['creatorRef'] as DocumentReference?;
    _creatorName = snapshotData['creatorName'] as String?;
    _buzzDesc = snapshotData['buzzDesc'] as String?;
    _photos = getDataList(snapshotData['photos']);
    _location = snapshotData['location'] as LatLng?;
    _customLocation = snapshotData['customLocation'] as String?;
    _dateTime = snapshotData['dateTime'] as DateTime?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _visibility = snapshotData['visibility'] as String?;
    _invitedUsers = getDataList(snapshotData['invitedUsers']);
    _hiveRef = snapshotData['hiveRef'] as DocumentReference?;
    _expiresAt = snapshotData['expiresAt'] as DateTime?;
    _isRepost = snapshotData['isRepost'] as bool?;
    _isPrivate = snapshotData['isPrivate'] as bool?;
    _isPublic = snapshotData['isPublic'] as bool?;
    _hivePostTitle = snapshotData['hivePostTitle'] as String?;
    _mapLocationName = snapshotData['mapLocationName'] as String?;
    _numComments = castToType<int>(snapshotData['numComments']);
    _createdInGroupChat = snapshotData['createdInGroupChat'] as bool?;
    _groupRefs = getDataList(snapshotData['groupRefs']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('feed');

  static Stream<FeedRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FeedRecord.fromSnapshot(s));

  static Future<FeedRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FeedRecord.fromSnapshot(s));

  static FeedRecord fromSnapshot(DocumentSnapshot snapshot) => FeedRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FeedRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FeedRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FeedRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FeedRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFeedRecordData({
  DocumentReference? creatorRef,
  String? creatorName,
  String? buzzDesc,
  LatLng? location,
  String? customLocation,
  DateTime? dateTime,
  DateTime? createdAt,
  String? visibility,
  DocumentReference? hiveRef,
  DateTime? expiresAt,
  bool? isRepost,
  bool? isPrivate,
  bool? isPublic,
  String? hivePostTitle,
  String? mapLocationName,
  int? numComments,
  bool? createdInGroupChat,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'creatorRef': creatorRef,
      'creatorName': creatorName,
      'buzzDesc': buzzDesc,
      'location': location,
      'customLocation': customLocation,
      'dateTime': dateTime,
      'createdAt': createdAt,
      'visibility': visibility,
      'hiveRef': hiveRef,
      'expiresAt': expiresAt,
      'isRepost': isRepost,
      'isPrivate': isPrivate,
      'isPublic': isPublic,
      'hivePostTitle': hivePostTitle,
      'mapLocationName': mapLocationName,
      'numComments': numComments,
      'createdInGroupChat': createdInGroupChat,
    }.withoutNulls,
  );

  return firestoreData;
}

class FeedRecordDocumentEquality implements Equality<FeedRecord> {
  const FeedRecordDocumentEquality();

  @override
  bool equals(FeedRecord? e1, FeedRecord? e2) {
    const listEquality = ListEquality();
    return e1?.creatorRef == e2?.creatorRef &&
        e1?.creatorName == e2?.creatorName &&
        e1?.buzzDesc == e2?.buzzDesc &&
        listEquality.equals(e1?.photos, e2?.photos) &&
        e1?.location == e2?.location &&
        e1?.customLocation == e2?.customLocation &&
        e1?.dateTime == e2?.dateTime &&
        e1?.createdAt == e2?.createdAt &&
        e1?.visibility == e2?.visibility &&
        listEquality.equals(e1?.invitedUsers, e2?.invitedUsers) &&
        e1?.hiveRef == e2?.hiveRef &&
        e1?.expiresAt == e2?.expiresAt &&
        e1?.isRepost == e2?.isRepost &&
        e1?.isPrivate == e2?.isPrivate &&
        e1?.isPublic == e2?.isPublic &&
        e1?.hivePostTitle == e2?.hivePostTitle &&
        e1?.mapLocationName == e2?.mapLocationName &&
        e1?.numComments == e2?.numComments &&
        e1?.createdInGroupChat == e2?.createdInGroupChat &&
        listEquality.equals(e1?.groupRefs, e2?.groupRefs);
  }

  @override
  int hash(FeedRecord? e) => const ListEquality().hash([
        e?.creatorRef,
        e?.creatorName,
        e?.buzzDesc,
        e?.photos,
        e?.location,
        e?.customLocation,
        e?.dateTime,
        e?.createdAt,
        e?.visibility,
        e?.invitedUsers,
        e?.hiveRef,
        e?.expiresAt,
        e?.isRepost,
        e?.isPrivate,
        e?.isPublic,
        e?.hivePostTitle,
        e?.mapLocationName,
        e?.numComments,
        e?.createdInGroupChat,
        e?.groupRefs
      ]);

  @override
  bool isValidKey(Object? o) => o is FeedRecord;
}
