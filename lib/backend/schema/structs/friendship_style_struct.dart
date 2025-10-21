// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class FriendshipStyleStruct extends FFFirebaseStruct {
  FriendshipStyleStruct({
    String? name,
    String? image,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _image = image,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  static FriendshipStyleStruct fromMap(Map<String, dynamic> data) =>
      FriendshipStyleStruct(
        name: data['name'] as String?,
        image: data['image'] as String?,
      );

  static FriendshipStyleStruct? maybeFromMap(dynamic data) => data is Map
      ? FriendshipStyleStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'image': _image,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
      }.withoutNulls;

  static FriendshipStyleStruct fromSerializableMap(Map<String, dynamic> data) =>
      FriendshipStyleStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'FriendshipStyleStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FriendshipStyleStruct &&
        name == other.name &&
        image == other.image;
  }

  @override
  int get hashCode => const ListEquality().hash([name, image]);
}

FriendshipStyleStruct createFriendshipStyleStruct({
  String? name,
  String? image,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    FriendshipStyleStruct(
      name: name,
      image: image,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

FriendshipStyleStruct? updateFriendshipStyleStruct(
  FriendshipStyleStruct? friendshipStyle, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    friendshipStyle
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addFriendshipStyleStructData(
  Map<String, dynamic> firestoreData,
  FriendshipStyleStruct? friendshipStyle,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (friendshipStyle == null) {
    return;
  }
  if (friendshipStyle.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && friendshipStyle.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final friendshipStyleData =
      getFriendshipStyleFirestoreData(friendshipStyle, forFieldValue);
  final nestedData =
      friendshipStyleData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = friendshipStyle.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getFriendshipStyleFirestoreData(
  FriendshipStyleStruct? friendshipStyle, [
  bool forFieldValue = false,
]) {
  if (friendshipStyle == null) {
    return {};
  }
  final firestoreData = mapToFirestore(friendshipStyle.toMap());

  // Add any Firestore field values
  friendshipStyle.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getFriendshipStyleListFirestoreData(
  List<FriendshipStyleStruct>? friendshipStyles,
) =>
    friendshipStyles
        ?.map((e) => getFriendshipStyleFirestoreData(e, true))
        .toList() ??
    [];
