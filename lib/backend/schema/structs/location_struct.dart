// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class LocationStruct extends FFFirebaseStruct {
  LocationStruct({
    LatLng? map,
    String? customLocation,
    String? mapName,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _map = map,
        _customLocation = customLocation,
        _mapName = mapName,
        super(firestoreUtilData);

  // "map" field.
  LatLng? _map;
  LatLng? get map => _map;
  set map(LatLng? val) => _map = val;

  bool hasMap() => _map != null;

  // "customLocation" field.
  String? _customLocation;
  String get customLocation => _customLocation ?? '';
  set customLocation(String? val) => _customLocation = val;

  bool hasCustomLocation() => _customLocation != null;

  // "mapName" field.
  String? _mapName;
  String get mapName => _mapName ?? '';
  set mapName(String? val) => _mapName = val;

  bool hasMapName() => _mapName != null;

  static LocationStruct fromMap(Map<String, dynamic> data) => LocationStruct(
        map: data['map'] as LatLng?,
        customLocation: data['customLocation'] as String?,
        mapName: data['mapName'] as String?,
      );

  static LocationStruct? maybeFromMap(dynamic data) =>
      data is Map ? LocationStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'map': _map,
        'customLocation': _customLocation,
        'mapName': _mapName,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'map': serializeParam(
          _map,
          ParamType.LatLng,
        ),
        'customLocation': serializeParam(
          _customLocation,
          ParamType.String,
        ),
        'mapName': serializeParam(
          _mapName,
          ParamType.String,
        ),
      }.withoutNulls;

  static LocationStruct fromSerializableMap(Map<String, dynamic> data) =>
      LocationStruct(
        map: deserializeParam(
          data['map'],
          ParamType.LatLng,
          false,
        ),
        customLocation: deserializeParam(
          data['customLocation'],
          ParamType.String,
          false,
        ),
        mapName: deserializeParam(
          data['mapName'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'LocationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LocationStruct &&
        map == other.map &&
        customLocation == other.customLocation &&
        mapName == other.mapName;
  }

  @override
  int get hashCode => const ListEquality().hash([map, customLocation, mapName]);
}

LocationStruct createLocationStruct({
  LatLng? map,
  String? customLocation,
  String? mapName,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LocationStruct(
      map: map,
      customLocation: customLocation,
      mapName: mapName,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LocationStruct? updateLocationStruct(
  LocationStruct? location, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    location
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLocationStructData(
  Map<String, dynamic> firestoreData,
  LocationStruct? location,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (location == null) {
    return;
  }
  if (location.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && location.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final locationData = getLocationFirestoreData(location, forFieldValue);
  final nestedData = locationData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = location.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLocationFirestoreData(
  LocationStruct? location, [
  bool forFieldValue = false,
]) {
  if (location == null) {
    return {};
  }
  final firestoreData = mapToFirestore(location.toMap());

  // Add any Firestore field values
  location.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLocationListFirestoreData(
  List<LocationStruct>? locations,
) =>
    locations?.map((e) => getLocationFirestoreData(e, true)).toList() ?? [];
