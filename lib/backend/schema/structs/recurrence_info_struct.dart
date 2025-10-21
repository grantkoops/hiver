// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RecurrenceInfoStruct extends FFFirebaseStruct {
  RecurrenceInfoStruct({
    String? recurs,
    String? recursOn,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _recurs = recurs,
        _recursOn = recursOn,
        super(firestoreUtilData);

  // "recurs" field.
  String? _recurs;
  String get recurs => _recurs ?? '';
  set recurs(String? val) => _recurs = val;

  bool hasRecurs() => _recurs != null;

  // "recursOn" field.
  String? _recursOn;
  String get recursOn => _recursOn ?? '';
  set recursOn(String? val) => _recursOn = val;

  bool hasRecursOn() => _recursOn != null;

  static RecurrenceInfoStruct fromMap(Map<String, dynamic> data) =>
      RecurrenceInfoStruct(
        recurs: data['recurs'] as String?,
        recursOn: data['recursOn'] as String?,
      );

  static RecurrenceInfoStruct? maybeFromMap(dynamic data) => data is Map
      ? RecurrenceInfoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'recurs': _recurs,
        'recursOn': _recursOn,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'recurs': serializeParam(
          _recurs,
          ParamType.String,
        ),
        'recursOn': serializeParam(
          _recursOn,
          ParamType.String,
        ),
      }.withoutNulls;

  static RecurrenceInfoStruct fromSerializableMap(Map<String, dynamic> data) =>
      RecurrenceInfoStruct(
        recurs: deserializeParam(
          data['recurs'],
          ParamType.String,
          false,
        ),
        recursOn: deserializeParam(
          data['recursOn'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RecurrenceInfoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RecurrenceInfoStruct &&
        recurs == other.recurs &&
        recursOn == other.recursOn;
  }

  @override
  int get hashCode => const ListEquality().hash([recurs, recursOn]);
}

RecurrenceInfoStruct createRecurrenceInfoStruct({
  String? recurs,
  String? recursOn,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RecurrenceInfoStruct(
      recurs: recurs,
      recursOn: recursOn,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RecurrenceInfoStruct? updateRecurrenceInfoStruct(
  RecurrenceInfoStruct? recurrenceInfo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    recurrenceInfo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRecurrenceInfoStructData(
  Map<String, dynamic> firestoreData,
  RecurrenceInfoStruct? recurrenceInfo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (recurrenceInfo == null) {
    return;
  }
  if (recurrenceInfo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && recurrenceInfo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final recurrenceInfoData =
      getRecurrenceInfoFirestoreData(recurrenceInfo, forFieldValue);
  final nestedData =
      recurrenceInfoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = recurrenceInfo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRecurrenceInfoFirestoreData(
  RecurrenceInfoStruct? recurrenceInfo, [
  bool forFieldValue = false,
]) {
  if (recurrenceInfo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(recurrenceInfo.toMap());

  // Add any Firestore field values
  recurrenceInfo.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRecurrenceInfoListFirestoreData(
  List<RecurrenceInfoStruct>? recurrenceInfos,
) =>
    recurrenceInfos
        ?.map((e) => getRecurrenceInfoFirestoreData(e, true))
        .toList() ??
    [];
