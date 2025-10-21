// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BusinessInfoStruct extends FFFirebaseStruct {
  BusinessInfoStruct({
    String? businessName,
    String? businessUsername,
    String? businessPhone,
    String? businessURL,
    LatLng? businessCoordinates,
    String? businessAddress,
    String? businessDescription,
    List<String>? businessPhotos,
    List<String>? businessAtmosphere,
    List<String>? businessAudience,
    List<String>? businessAmenities,
    List<BusinessHoursStruct>? businessHours,
    String? businessHeaderPhoto,
    bool? displayBusinessContactInfo,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _businessName = businessName,
        _businessUsername = businessUsername,
        _businessPhone = businessPhone,
        _businessURL = businessURL,
        _businessCoordinates = businessCoordinates,
        _businessAddress = businessAddress,
        _businessDescription = businessDescription,
        _businessPhotos = businessPhotos,
        _businessAtmosphere = businessAtmosphere,
        _businessAudience = businessAudience,
        _businessAmenities = businessAmenities,
        _businessHours = businessHours,
        _businessHeaderPhoto = businessHeaderPhoto,
        _displayBusinessContactInfo = displayBusinessContactInfo,
        super(firestoreUtilData);

  // "businessName" field.
  String? _businessName;
  String get businessName => _businessName ?? '';
  set businessName(String? val) => _businessName = val;

  bool hasBusinessName() => _businessName != null;

  // "businessUsername" field.
  String? _businessUsername;
  String get businessUsername => _businessUsername ?? '';
  set businessUsername(String? val) => _businessUsername = val;

  bool hasBusinessUsername() => _businessUsername != null;

  // "businessPhone" field.
  String? _businessPhone;
  String get businessPhone => _businessPhone ?? '';
  set businessPhone(String? val) => _businessPhone = val;

  bool hasBusinessPhone() => _businessPhone != null;

  // "businessURL" field.
  String? _businessURL;
  String get businessURL => _businessURL ?? '';
  set businessURL(String? val) => _businessURL = val;

  bool hasBusinessURL() => _businessURL != null;

  // "businessCoordinates" field.
  LatLng? _businessCoordinates;
  LatLng? get businessCoordinates => _businessCoordinates;
  set businessCoordinates(LatLng? val) => _businessCoordinates = val;

  bool hasBusinessCoordinates() => _businessCoordinates != null;

  // "businessAddress" field.
  String? _businessAddress;
  String get businessAddress => _businessAddress ?? '';
  set businessAddress(String? val) => _businessAddress = val;

  bool hasBusinessAddress() => _businessAddress != null;

  // "businessDescription" field.
  String? _businessDescription;
  String get businessDescription => _businessDescription ?? '';
  set businessDescription(String? val) => _businessDescription = val;

  bool hasBusinessDescription() => _businessDescription != null;

  // "businessPhotos" field.
  List<String>? _businessPhotos;
  List<String> get businessPhotos => _businessPhotos ?? const [];
  set businessPhotos(List<String>? val) => _businessPhotos = val;

  void updateBusinessPhotos(Function(List<String>) updateFn) {
    updateFn(_businessPhotos ??= []);
  }

  bool hasBusinessPhotos() => _businessPhotos != null;

  // "businessAtmosphere" field.
  List<String>? _businessAtmosphere;
  List<String> get businessAtmosphere => _businessAtmosphere ?? const [];
  set businessAtmosphere(List<String>? val) => _businessAtmosphere = val;

  void updateBusinessAtmosphere(Function(List<String>) updateFn) {
    updateFn(_businessAtmosphere ??= []);
  }

  bool hasBusinessAtmosphere() => _businessAtmosphere != null;

  // "businessAudience" field.
  List<String>? _businessAudience;
  List<String> get businessAudience => _businessAudience ?? const [];
  set businessAudience(List<String>? val) => _businessAudience = val;

  void updateBusinessAudience(Function(List<String>) updateFn) {
    updateFn(_businessAudience ??= []);
  }

  bool hasBusinessAudience() => _businessAudience != null;

  // "businessAmenities" field.
  List<String>? _businessAmenities;
  List<String> get businessAmenities => _businessAmenities ?? const [];
  set businessAmenities(List<String>? val) => _businessAmenities = val;

  void updateBusinessAmenities(Function(List<String>) updateFn) {
    updateFn(_businessAmenities ??= []);
  }

  bool hasBusinessAmenities() => _businessAmenities != null;

  // "businessHours" field.
  List<BusinessHoursStruct>? _businessHours;
  List<BusinessHoursStruct> get businessHours => _businessHours ?? const [];
  set businessHours(List<BusinessHoursStruct>? val) => _businessHours = val;

  void updateBusinessHours(Function(List<BusinessHoursStruct>) updateFn) {
    updateFn(_businessHours ??= []);
  }

  bool hasBusinessHours() => _businessHours != null;

  // "businessHeaderPhoto" field.
  String? _businessHeaderPhoto;
  String get businessHeaderPhoto => _businessHeaderPhoto ?? '';
  set businessHeaderPhoto(String? val) => _businessHeaderPhoto = val;

  bool hasBusinessHeaderPhoto() => _businessHeaderPhoto != null;

  // "displayBusinessContactInfo" field.
  bool? _displayBusinessContactInfo;
  bool get displayBusinessContactInfo => _displayBusinessContactInfo ?? false;
  set displayBusinessContactInfo(bool? val) =>
      _displayBusinessContactInfo = val;

  bool hasDisplayBusinessContactInfo() => _displayBusinessContactInfo != null;

  static BusinessInfoStruct fromMap(Map<String, dynamic> data) =>
      BusinessInfoStruct(
        businessName: data['businessName'] as String?,
        businessUsername: data['businessUsername'] as String?,
        businessPhone: data['businessPhone'] as String?,
        businessURL: data['businessURL'] as String?,
        businessCoordinates: data['businessCoordinates'] as LatLng?,
        businessAddress: data['businessAddress'] as String?,
        businessDescription: data['businessDescription'] as String?,
        businessPhotos: getDataList(data['businessPhotos']),
        businessAtmosphere: getDataList(data['businessAtmosphere']),
        businessAudience: getDataList(data['businessAudience']),
        businessAmenities: getDataList(data['businessAmenities']),
        businessHours: getStructList(
          data['businessHours'],
          BusinessHoursStruct.fromMap,
        ),
        businessHeaderPhoto: data['businessHeaderPhoto'] as String?,
        displayBusinessContactInfo: data['displayBusinessContactInfo'] as bool?,
      );

  static BusinessInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? BusinessInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'businessName': _businessName,
        'businessUsername': _businessUsername,
        'businessPhone': _businessPhone,
        'businessURL': _businessURL,
        'businessCoordinates': _businessCoordinates,
        'businessAddress': _businessAddress,
        'businessDescription': _businessDescription,
        'businessPhotos': _businessPhotos,
        'businessAtmosphere': _businessAtmosphere,
        'businessAudience': _businessAudience,
        'businessAmenities': _businessAmenities,
        'businessHours': _businessHours?.map((e) => e.toMap()).toList(),
        'businessHeaderPhoto': _businessHeaderPhoto,
        'displayBusinessContactInfo': _displayBusinessContactInfo,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'businessName': serializeParam(
          _businessName,
          ParamType.String,
        ),
        'businessUsername': serializeParam(
          _businessUsername,
          ParamType.String,
        ),
        'businessPhone': serializeParam(
          _businessPhone,
          ParamType.String,
        ),
        'businessURL': serializeParam(
          _businessURL,
          ParamType.String,
        ),
        'businessCoordinates': serializeParam(
          _businessCoordinates,
          ParamType.LatLng,
        ),
        'businessAddress': serializeParam(
          _businessAddress,
          ParamType.String,
        ),
        'businessDescription': serializeParam(
          _businessDescription,
          ParamType.String,
        ),
        'businessPhotos': serializeParam(
          _businessPhotos,
          ParamType.String,
          isList: true,
        ),
        'businessAtmosphere': serializeParam(
          _businessAtmosphere,
          ParamType.String,
          isList: true,
        ),
        'businessAudience': serializeParam(
          _businessAudience,
          ParamType.String,
          isList: true,
        ),
        'businessAmenities': serializeParam(
          _businessAmenities,
          ParamType.String,
          isList: true,
        ),
        'businessHours': serializeParam(
          _businessHours,
          ParamType.DataStruct,
          isList: true,
        ),
        'businessHeaderPhoto': serializeParam(
          _businessHeaderPhoto,
          ParamType.String,
        ),
        'displayBusinessContactInfo': serializeParam(
          _displayBusinessContactInfo,
          ParamType.bool,
        ),
      }.withoutNulls;

  static BusinessInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      BusinessInfoStruct(
        businessName: deserializeParam(
          data['businessName'],
          ParamType.String,
          false,
        ),
        businessUsername: deserializeParam(
          data['businessUsername'],
          ParamType.String,
          false,
        ),
        businessPhone: deserializeParam(
          data['businessPhone'],
          ParamType.String,
          false,
        ),
        businessURL: deserializeParam(
          data['businessURL'],
          ParamType.String,
          false,
        ),
        businessCoordinates: deserializeParam(
          data['businessCoordinates'],
          ParamType.LatLng,
          false,
        ),
        businessAddress: deserializeParam(
          data['businessAddress'],
          ParamType.String,
          false,
        ),
        businessDescription: deserializeParam(
          data['businessDescription'],
          ParamType.String,
          false,
        ),
        businessPhotos: deserializeParam<String>(
          data['businessPhotos'],
          ParamType.String,
          true,
        ),
        businessAtmosphere: deserializeParam<String>(
          data['businessAtmosphere'],
          ParamType.String,
          true,
        ),
        businessAudience: deserializeParam<String>(
          data['businessAudience'],
          ParamType.String,
          true,
        ),
        businessAmenities: deserializeParam<String>(
          data['businessAmenities'],
          ParamType.String,
          true,
        ),
        businessHours: deserializeStructParam<BusinessHoursStruct>(
          data['businessHours'],
          ParamType.DataStruct,
          true,
          structBuilder: BusinessHoursStruct.fromSerializableMap,
        ),
        businessHeaderPhoto: deserializeParam(
          data['businessHeaderPhoto'],
          ParamType.String,
          false,
        ),
        displayBusinessContactInfo: deserializeParam(
          data['displayBusinessContactInfo'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'BusinessInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is BusinessInfoStruct &&
        businessName == other.businessName &&
        businessUsername == other.businessUsername &&
        businessPhone == other.businessPhone &&
        businessURL == other.businessURL &&
        businessCoordinates == other.businessCoordinates &&
        businessAddress == other.businessAddress &&
        businessDescription == other.businessDescription &&
        listEquality.equals(businessPhotos, other.businessPhotos) &&
        listEquality.equals(businessAtmosphere, other.businessAtmosphere) &&
        listEquality.equals(businessAudience, other.businessAudience) &&
        listEquality.equals(businessAmenities, other.businessAmenities) &&
        listEquality.equals(businessHours, other.businessHours) &&
        businessHeaderPhoto == other.businessHeaderPhoto &&
        displayBusinessContactInfo == other.displayBusinessContactInfo;
  }

  @override
  int get hashCode => const ListEquality().hash([
        businessName,
        businessUsername,
        businessPhone,
        businessURL,
        businessCoordinates,
        businessAddress,
        businessDescription,
        businessPhotos,
        businessAtmosphere,
        businessAudience,
        businessAmenities,
        businessHours,
        businessHeaderPhoto,
        displayBusinessContactInfo
      ]);
}

BusinessInfoStruct createBusinessInfoStruct({
  String? businessName,
  String? businessUsername,
  String? businessPhone,
  String? businessURL,
  LatLng? businessCoordinates,
  String? businessAddress,
  String? businessDescription,
  String? businessHeaderPhoto,
  bool? displayBusinessContactInfo,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BusinessInfoStruct(
      businessName: businessName,
      businessUsername: businessUsername,
      businessPhone: businessPhone,
      businessURL: businessURL,
      businessCoordinates: businessCoordinates,
      businessAddress: businessAddress,
      businessDescription: businessDescription,
      businessHeaderPhoto: businessHeaderPhoto,
      displayBusinessContactInfo: displayBusinessContactInfo,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BusinessInfoStruct? updateBusinessInfoStruct(
  BusinessInfoStruct? businessInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    businessInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBusinessInfoStructData(
  Map<String, dynamic> firestoreData,
  BusinessInfoStruct? businessInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (businessInfo == null) {
    return;
  }
  if (businessInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && businessInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final businessInfoData =
      getBusinessInfoFirestoreData(businessInfo, forFieldValue);
  final nestedData =
      businessInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = businessInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBusinessInfoFirestoreData(
  BusinessInfoStruct? businessInfo, [
  bool forFieldValue = false,
]) {
  if (businessInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(businessInfo.toMap());

  // Add any Firestore field values
  businessInfo.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBusinessInfoListFirestoreData(
  List<BusinessInfoStruct>? businessInfos,
) =>
    businessInfos?.map((e) => getBusinessInfoFirestoreData(e, true)).toList() ??
    [];
