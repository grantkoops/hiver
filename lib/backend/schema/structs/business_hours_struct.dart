// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BusinessHoursStruct extends FFFirebaseStruct {
  BusinessHoursStruct({
    String? day,
    DateTime? openTime,
    DateTime? closeTime,
    bool? isOpen,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _day = day,
        _openTime = openTime,
        _closeTime = closeTime,
        _isOpen = isOpen,
        super(firestoreUtilData);

  // "day" field.
  String? _day;
  String get day => _day ?? '';
  set day(String? val) => _day = val;

  bool hasDay() => _day != null;

  // "openTime" field.
  DateTime? _openTime;
  DateTime? get openTime => _openTime;
  set openTime(DateTime? val) => _openTime = val;

  bool hasOpenTime() => _openTime != null;

  // "closeTime" field.
  DateTime? _closeTime;
  DateTime? get closeTime => _closeTime;
  set closeTime(DateTime? val) => _closeTime = val;

  bool hasCloseTime() => _closeTime != null;

  // "isOpen" field.
  bool? _isOpen;
  bool get isOpen => _isOpen ?? false;
  set isOpen(bool? val) => _isOpen = val;

  bool hasIsOpen() => _isOpen != null;

  static BusinessHoursStruct fromMap(Map<String, dynamic> data) =>
      BusinessHoursStruct(
        day: data['day'] as String?,
        openTime: data['openTime'] as DateTime?,
        closeTime: data['closeTime'] as DateTime?,
        isOpen: data['isOpen'] as bool?,
      );

  static BusinessHoursStruct? maybeFromMap(dynamic data) => data is Map
      ? BusinessHoursStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'day': _day,
        'openTime': _openTime,
        'closeTime': _closeTime,
        'isOpen': _isOpen,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'day': serializeParam(
          _day,
          ParamType.String,
        ),
        'openTime': serializeParam(
          _openTime,
          ParamType.DateTime,
        ),
        'closeTime': serializeParam(
          _closeTime,
          ParamType.DateTime,
        ),
        'isOpen': serializeParam(
          _isOpen,
          ParamType.bool,
        ),
      }.withoutNulls;

  static BusinessHoursStruct fromSerializableMap(Map<String, dynamic> data) =>
      BusinessHoursStruct(
        day: deserializeParam(
          data['day'],
          ParamType.String,
          false,
        ),
        openTime: deserializeParam(
          data['openTime'],
          ParamType.DateTime,
          false,
        ),
        closeTime: deserializeParam(
          data['closeTime'],
          ParamType.DateTime,
          false,
        ),
        isOpen: deserializeParam(
          data['isOpen'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'BusinessHoursStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BusinessHoursStruct &&
        day == other.day &&
        openTime == other.openTime &&
        closeTime == other.closeTime &&
        isOpen == other.isOpen;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([day, openTime, closeTime, isOpen]);
}

BusinessHoursStruct createBusinessHoursStruct({
  String? day,
  DateTime? openTime,
  DateTime? closeTime,
  bool? isOpen,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BusinessHoursStruct(
      day: day,
      openTime: openTime,
      closeTime: closeTime,
      isOpen: isOpen,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BusinessHoursStruct? updateBusinessHoursStruct(
  BusinessHoursStruct? businessHours, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    businessHours
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBusinessHoursStructData(
  Map<String, dynamic> firestoreData,
  BusinessHoursStruct? businessHours,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (businessHours == null) {
    return;
  }
  if (businessHours.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && businessHours.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final businessHoursData =
      getBusinessHoursFirestoreData(businessHours, forFieldValue);
  final nestedData =
      businessHoursData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = businessHours.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBusinessHoursFirestoreData(
  BusinessHoursStruct? businessHours, [
  bool forFieldValue = false,
]) {
  if (businessHours == null) {
    return {};
  }
  final firestoreData = mapToFirestore(businessHours.toMap());

  // Add any Firestore field values
  businessHours.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBusinessHoursListFirestoreData(
  List<BusinessHoursStruct>? businessHourss,
) =>
    businessHourss
        ?.map((e) => getBusinessHoursFirestoreData(e, true))
        .toList() ??
    [];
