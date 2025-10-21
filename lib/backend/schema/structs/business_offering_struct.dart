// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BusinessOfferingStruct extends FFFirebaseStruct {
  BusinessOfferingStruct({
    String? offering,
    bool? isOffered,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _offering = offering,
        _isOffered = isOffered,
        super(firestoreUtilData);

  // "offering" field.
  String? _offering;
  String get offering => _offering ?? '';
  set offering(String? val) => _offering = val;

  bool hasOffering() => _offering != null;

  // "isOffered" field.
  bool? _isOffered;
  bool get isOffered => _isOffered ?? false;
  set isOffered(bool? val) => _isOffered = val;

  bool hasIsOffered() => _isOffered != null;

  static BusinessOfferingStruct fromMap(Map<String, dynamic> data) =>
      BusinessOfferingStruct(
        offering: data['offering'] as String?,
        isOffered: data['isOffered'] as bool?,
      );

  static BusinessOfferingStruct? maybeFromMap(dynamic data) => data is Map
      ? BusinessOfferingStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'offering': _offering,
        'isOffered': _isOffered,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'offering': serializeParam(
          _offering,
          ParamType.String,
        ),
        'isOffered': serializeParam(
          _isOffered,
          ParamType.bool,
        ),
      }.withoutNulls;

  static BusinessOfferingStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      BusinessOfferingStruct(
        offering: deserializeParam(
          data['offering'],
          ParamType.String,
          false,
        ),
        isOffered: deserializeParam(
          data['isOffered'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'BusinessOfferingStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BusinessOfferingStruct &&
        offering == other.offering &&
        isOffered == other.isOffered;
  }

  @override
  int get hashCode => const ListEquality().hash([offering, isOffered]);
}

BusinessOfferingStruct createBusinessOfferingStruct({
  String? offering,
  bool? isOffered,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BusinessOfferingStruct(
      offering: offering,
      isOffered: isOffered,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BusinessOfferingStruct? updateBusinessOfferingStruct(
  BusinessOfferingStruct? businessOffering, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    businessOffering
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBusinessOfferingStructData(
  Map<String, dynamic> firestoreData,
  BusinessOfferingStruct? businessOffering,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (businessOffering == null) {
    return;
  }
  if (businessOffering.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && businessOffering.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final businessOfferingData =
      getBusinessOfferingFirestoreData(businessOffering, forFieldValue);
  final nestedData =
      businessOfferingData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = businessOffering.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBusinessOfferingFirestoreData(
  BusinessOfferingStruct? businessOffering, [
  bool forFieldValue = false,
]) {
  if (businessOffering == null) {
    return {};
  }
  final firestoreData = mapToFirestore(businessOffering.toMap());

  // Add any Firestore field values
  businessOffering.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBusinessOfferingListFirestoreData(
  List<BusinessOfferingStruct>? businessOfferings,
) =>
    businessOfferings
        ?.map((e) => getBusinessOfferingFirestoreData(e, true))
        .toList() ??
    [];
