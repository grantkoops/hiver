import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "numHives" field.
  int? _numHives;
  int get numHives => _numHives ?? 0;
  bool hasNumHives() => _numHives != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "connections" field.
  List<DocumentReference>? _connections;
  List<DocumentReference> get connections => _connections ?? const [];
  bool hasConnections() => _connections != null;

  // "interests" field.
  List<String>? _interests;
  List<String> get interests => _interests ?? const [];
  bool hasInterests() => _interests != null;

  // "birthday" field.
  DateTime? _birthday;
  DateTime? get birthday => _birthday;
  bool hasBirthday() => _birthday != null;

  // "gender" field.
  String? _gender;
  String get gender => _gender ?? '';
  bool hasGender() => _gender != null;

  // "requestsReferences" field.
  List<DocumentReference>? _requestsReferences;
  List<DocumentReference> get requestsReferences =>
      _requestsReferences ?? const [];
  bool hasRequestsReferences() => _requestsReferences != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "savedHivesReferences" field.
  List<DocumentReference>? _savedHivesReferences;
  List<DocumentReference> get savedHivesReferences =>
      _savedHivesReferences ?? const [];
  bool hasSavedHivesReferences() => _savedHivesReferences != null;

  // "reportedHivesReferences" field.
  List<DocumentReference>? _reportedHivesReferences;
  List<DocumentReference> get reportedHivesReferences =>
      _reportedHivesReferences ?? const [];
  bool hasReportedHivesReferences() => _reportedHivesReferences != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "hivesGoingTo" field.
  List<DocumentReference>? _hivesGoingTo;
  List<DocumentReference> get hivesGoingTo => _hivesGoingTo ?? const [];
  bool hasHivesGoingTo() => _hivesGoingTo != null;

  // "passionsRef" field.
  List<DocumentReference>? _passionsRef;
  List<DocumentReference> get passionsRef => _passionsRef ?? const [];
  bool hasPassionsRef() => _passionsRef != null;

  // "blockedUsers" field.
  List<DocumentReference>? _blockedUsers;
  List<DocumentReference> get blockedUsers => _blockedUsers ?? const [];
  bool hasBlockedUsers() => _blockedUsers != null;

  // "previous_username" field.
  String? _previousUsername;
  String get previousUsername => _previousUsername ?? '';
  bool hasPreviousUsername() => _previousUsername != null;

  // "numberUnseenNotifications" field.
  int? _numberUnseenNotifications;
  int get numberUnseenNotifications => _numberUnseenNotifications ?? 0;
  bool hasNumberUnseenNotifications() => _numberUnseenNotifications != null;

  // "numberUnseenMessages" field.
  int? _numberUnseenMessages;
  int get numberUnseenMessages => _numberUnseenMessages ?? 0;
  bool hasNumberUnseenMessages() => _numberUnseenMessages != null;

  // "isAdmin" field.
  bool? _isAdmin;
  bool get isAdmin => _isAdmin ?? false;
  bool hasIsAdmin() => _isAdmin != null;

  // "friendship_styles" field.
  List<String>? _friendshipStyles;
  List<String> get friendshipStyles => _friendshipStyles ?? const [];
  bool hasFriendshipStyles() => _friendshipStyles != null;

  // "business_name" field.
  String? _businessName;
  String get businessName => _businessName ?? '';
  bool hasBusinessName() => _businessName != null;

  // "business_coordinates" field.
  LatLng? _businessCoordinates;
  LatLng? get businessCoordinates => _businessCoordinates;
  bool hasBusinessCoordinates() => _businessCoordinates != null;

  // "business_address" field.
  String? _businessAddress;
  String get businessAddress => _businessAddress ?? '';
  bool hasBusinessAddress() => _businessAddress != null;

  // "business_description" field.
  String? _businessDescription;
  String get businessDescription => _businessDescription ?? '';
  bool hasBusinessDescription() => _businessDescription != null;

  // "business_hours" field.
  List<BusinessHoursStruct>? _businessHours;
  List<BusinessHoursStruct> get businessHours => _businessHours ?? const [];
  bool hasBusinessHours() => _businessHours != null;

  // "business_atmosphere_types" field.
  List<String>? _businessAtmosphereTypes;
  List<String> get businessAtmosphereTypes =>
      _businessAtmosphereTypes ?? const [];
  bool hasBusinessAtmosphereTypes() => _businessAtmosphereTypes != null;

  // "business_audience_types" field.
  List<String>? _businessAudienceTypes;
  List<String> get businessAudienceTypes => _businessAudienceTypes ?? const [];
  bool hasBusinessAudienceTypes() => _businessAudienceTypes != null;

  // "business_experience_types" field.
  List<String>? _businessExperienceTypes;
  List<String> get businessExperienceTypes =>
      _businessExperienceTypes ?? const [];
  bool hasBusinessExperienceTypes() => _businessExperienceTypes != null;

  // "business_type" field.
  String? _businessType;
  String get businessType => _businessType ?? '';
  bool hasBusinessType() => _businessType != null;

  // "isBusinessAccount" field.
  bool? _isBusinessAccount;
  bool get isBusinessAccount => _isBusinessAccount ?? false;
  bool hasIsBusinessAccount() => _isBusinessAccount != null;

  // "business_photos" field.
  List<String>? _businessPhotos;
  List<String> get businessPhotos => _businessPhotos ?? const [];
  bool hasBusinessPhotos() => _businessPhotos != null;

  // "business_link" field.
  String? _businessLink;
  String get businessLink => _businessLink ?? '';
  bool hasBusinessLink() => _businessLink != null;

  // "business_followers" field.
  List<DocumentReference>? _businessFollowers;
  List<DocumentReference> get businessFollowers =>
      _businessFollowers ?? const [];
  bool hasBusinessFollowers() => _businessFollowers != null;

  // "business_upcoming_hives" field.
  List<DocumentReference>? _businessUpcomingHives;
  List<DocumentReference> get businessUpcomingHives =>
      _businessUpcomingHives ?? const [];
  bool hasBusinessUpcomingHives() => _businessUpcomingHives != null;

  // "business_ammenities" field.
  List<String>? _businessAmmenities;
  List<String> get businessAmmenities => _businessAmmenities ?? const [];
  bool hasBusinessAmmenities() => _businessAmmenities != null;

  // "business_header_photo" field.
  String? _businessHeaderPhoto;
  String get businessHeaderPhoto => _businessHeaderPhoto ?? '';
  bool hasBusinessHeaderPhoto() => _businessHeaderPhoto != null;

  // "displayBusinessContactInfo" field.
  bool? _displayBusinessContactInfo;
  bool get displayBusinessContactInfo => _displayBusinessContactInfo ?? false;
  bool hasDisplayBusinessContactInfo() => _displayBusinessContactInfo != null;

  // "isOnboardingComplete" field.
  bool? _isOnboardingComplete;
  bool get isOnboardingComplete => _isOnboardingComplete ?? false;
  bool hasIsOnboardingComplete() => _isOnboardingComplete != null;

  // "reportedBuzzReferences" field.
  List<DocumentReference>? _reportedBuzzReferences;
  List<DocumentReference> get reportedBuzzReferences =>
      _reportedBuzzReferences ?? const [];
  bool hasReportedBuzzReferences() => _reportedBuzzReferences != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _name = snapshotData['name'] as String?;
    _location = snapshotData['location'] as String?;
    _numHives = castToType<int>(snapshotData['numHives']);
    _bio = snapshotData['bio'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _connections = getDataList(snapshotData['connections']);
    _interests = getDataList(snapshotData['interests']);
    _birthday = snapshotData['birthday'] as DateTime?;
    _gender = snapshotData['gender'] as String?;
    _requestsReferences = getDataList(snapshotData['requestsReferences']);
    _status = snapshotData['status'] as String?;
    _savedHivesReferences = getDataList(snapshotData['savedHivesReferences']);
    _reportedHivesReferences =
        getDataList(snapshotData['reportedHivesReferences']);
    _photoUrl = snapshotData['photo_url'] as String?;
    _hivesGoingTo = getDataList(snapshotData['hivesGoingTo']);
    _passionsRef = getDataList(snapshotData['passionsRef']);
    _blockedUsers = getDataList(snapshotData['blockedUsers']);
    _previousUsername = snapshotData['previous_username'] as String?;
    _numberUnseenNotifications =
        castToType<int>(snapshotData['numberUnseenNotifications']);
    _numberUnseenMessages =
        castToType<int>(snapshotData['numberUnseenMessages']);
    _isAdmin = snapshotData['isAdmin'] as bool?;
    _friendshipStyles = getDataList(snapshotData['friendship_styles']);
    _businessName = snapshotData['business_name'] as String?;
    _businessCoordinates = snapshotData['business_coordinates'] as LatLng?;
    _businessAddress = snapshotData['business_address'] as String?;
    _businessDescription = snapshotData['business_description'] as String?;
    _businessHours = getStructList(
      snapshotData['business_hours'],
      BusinessHoursStruct.fromMap,
    );
    _businessAtmosphereTypes =
        getDataList(snapshotData['business_atmosphere_types']);
    _businessAudienceTypes =
        getDataList(snapshotData['business_audience_types']);
    _businessExperienceTypes =
        getDataList(snapshotData['business_experience_types']);
    _businessType = snapshotData['business_type'] as String?;
    _isBusinessAccount = snapshotData['isBusinessAccount'] as bool?;
    _businessPhotos = getDataList(snapshotData['business_photos']);
    _businessLink = snapshotData['business_link'] as String?;
    _businessFollowers = getDataList(snapshotData['business_followers']);
    _businessUpcomingHives =
        getDataList(snapshotData['business_upcoming_hives']);
    _businessAmmenities = getDataList(snapshotData['business_ammenities']);
    _businessHeaderPhoto = snapshotData['business_header_photo'] as String?;
    _displayBusinessContactInfo =
        snapshotData['displayBusinessContactInfo'] as bool?;
    _isOnboardingComplete = snapshotData['isOnboardingComplete'] as bool?;
    _reportedBuzzReferences =
        getDataList(snapshotData['reportedBuzzReferences']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? name,
  String? location,
  int? numHives,
  String? bio,
  String? displayName,
  DateTime? birthday,
  String? gender,
  String? status,
  String? photoUrl,
  String? previousUsername,
  int? numberUnseenNotifications,
  int? numberUnseenMessages,
  bool? isAdmin,
  String? businessName,
  LatLng? businessCoordinates,
  String? businessAddress,
  String? businessDescription,
  String? businessType,
  bool? isBusinessAccount,
  String? businessLink,
  String? businessHeaderPhoto,
  bool? displayBusinessContactInfo,
  bool? isOnboardingComplete,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'name': name,
      'location': location,
      'numHives': numHives,
      'bio': bio,
      'display_name': displayName,
      'birthday': birthday,
      'gender': gender,
      'status': status,
      'photo_url': photoUrl,
      'previous_username': previousUsername,
      'numberUnseenNotifications': numberUnseenNotifications,
      'numberUnseenMessages': numberUnseenMessages,
      'isAdmin': isAdmin,
      'business_name': businessName,
      'business_coordinates': businessCoordinates,
      'business_address': businessAddress,
      'business_description': businessDescription,
      'business_type': businessType,
      'isBusinessAccount': isBusinessAccount,
      'business_link': businessLink,
      'business_header_photo': businessHeaderPhoto,
      'displayBusinessContactInfo': displayBusinessContactInfo,
      'isOnboardingComplete': isOnboardingComplete,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.name == e2?.name &&
        e1?.location == e2?.location &&
        e1?.numHives == e2?.numHives &&
        e1?.bio == e2?.bio &&
        e1?.displayName == e2?.displayName &&
        listEquality.equals(e1?.connections, e2?.connections) &&
        listEquality.equals(e1?.interests, e2?.interests) &&
        e1?.birthday == e2?.birthday &&
        e1?.gender == e2?.gender &&
        listEquality.equals(e1?.requestsReferences, e2?.requestsReferences) &&
        e1?.status == e2?.status &&
        listEquality.equals(
            e1?.savedHivesReferences, e2?.savedHivesReferences) &&
        listEquality.equals(
            e1?.reportedHivesReferences, e2?.reportedHivesReferences) &&
        e1?.photoUrl == e2?.photoUrl &&
        listEquality.equals(e1?.hivesGoingTo, e2?.hivesGoingTo) &&
        listEquality.equals(e1?.passionsRef, e2?.passionsRef) &&
        listEquality.equals(e1?.blockedUsers, e2?.blockedUsers) &&
        e1?.previousUsername == e2?.previousUsername &&
        e1?.numberUnseenNotifications == e2?.numberUnseenNotifications &&
        e1?.numberUnseenMessages == e2?.numberUnseenMessages &&
        e1?.isAdmin == e2?.isAdmin &&
        listEquality.equals(e1?.friendshipStyles, e2?.friendshipStyles) &&
        e1?.businessName == e2?.businessName &&
        e1?.businessCoordinates == e2?.businessCoordinates &&
        e1?.businessAddress == e2?.businessAddress &&
        e1?.businessDescription == e2?.businessDescription &&
        listEquality.equals(e1?.businessHours, e2?.businessHours) &&
        listEquality.equals(
            e1?.businessAtmosphereTypes, e2?.businessAtmosphereTypes) &&
        listEquality.equals(
            e1?.businessAudienceTypes, e2?.businessAudienceTypes) &&
        listEquality.equals(
            e1?.businessExperienceTypes, e2?.businessExperienceTypes) &&
        e1?.businessType == e2?.businessType &&
        e1?.isBusinessAccount == e2?.isBusinessAccount &&
        listEquality.equals(e1?.businessPhotos, e2?.businessPhotos) &&
        e1?.businessLink == e2?.businessLink &&
        listEquality.equals(e1?.businessFollowers, e2?.businessFollowers) &&
        listEquality.equals(
            e1?.businessUpcomingHives, e2?.businessUpcomingHives) &&
        listEquality.equals(e1?.businessAmmenities, e2?.businessAmmenities) &&
        e1?.businessHeaderPhoto == e2?.businessHeaderPhoto &&
        e1?.displayBusinessContactInfo == e2?.displayBusinessContactInfo &&
        e1?.isOnboardingComplete == e2?.isOnboardingComplete &&
        listEquality.equals(
            e1?.reportedBuzzReferences, e2?.reportedBuzzReferences);
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.name,
        e?.location,
        e?.numHives,
        e?.bio,
        e?.displayName,
        e?.connections,
        e?.interests,
        e?.birthday,
        e?.gender,
        e?.requestsReferences,
        e?.status,
        e?.savedHivesReferences,
        e?.reportedHivesReferences,
        e?.photoUrl,
        e?.hivesGoingTo,
        e?.passionsRef,
        e?.blockedUsers,
        e?.previousUsername,
        e?.numberUnseenNotifications,
        e?.numberUnseenMessages,
        e?.isAdmin,
        e?.friendshipStyles,
        e?.businessName,
        e?.businessCoordinates,
        e?.businessAddress,
        e?.businessDescription,
        e?.businessHours,
        e?.businessAtmosphereTypes,
        e?.businessAudienceTypes,
        e?.businessExperienceTypes,
        e?.businessType,
        e?.isBusinessAccount,
        e?.businessPhotos,
        e?.businessLink,
        e?.businessFollowers,
        e?.businessUpcomingHives,
        e?.businessAmmenities,
        e?.businessHeaderPhoto,
        e?.displayBusinessContactInfo,
        e?.isOnboardingComplete,
        e?.reportedBuzzReferences
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
