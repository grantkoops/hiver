// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

/// Including Normal Chats & Hive Chats
class AllChatsStruct extends FFFirebaseStruct {
  AllChatsStruct({
    String? hiveName,
    String? authUserName,
    String? othUserName,
    bool? isHiveChat,
    DocumentReference? chatRef,
    DocumentReference? hiveChatRef,
    DateTime? lastMsgTime,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _hiveName = hiveName,
        _authUserName = authUserName,
        _othUserName = othUserName,
        _isHiveChat = isHiveChat,
        _chatRef = chatRef,
        _hiveChatRef = hiveChatRef,
        _lastMsgTime = lastMsgTime,
        super(firestoreUtilData);

  // "hiveName" field.
  String? _hiveName;
  String get hiveName => _hiveName ?? '';
  set hiveName(String? val) => _hiveName = val;

  bool hasHiveName() => _hiveName != null;

  // "authUserName" field.
  String? _authUserName;
  String get authUserName => _authUserName ?? '';
  set authUserName(String? val) => _authUserName = val;

  bool hasAuthUserName() => _authUserName != null;

  // "othUserName" field.
  String? _othUserName;
  String get othUserName => _othUserName ?? '';
  set othUserName(String? val) => _othUserName = val;

  bool hasOthUserName() => _othUserName != null;

  // "isHiveChat" field.
  bool? _isHiveChat;
  bool get isHiveChat => _isHiveChat ?? false;
  set isHiveChat(bool? val) => _isHiveChat = val;

  bool hasIsHiveChat() => _isHiveChat != null;

  // "chatRef" field.
  DocumentReference? _chatRef;
  DocumentReference? get chatRef => _chatRef;
  set chatRef(DocumentReference? val) => _chatRef = val;

  bool hasChatRef() => _chatRef != null;

  // "hiveChatRef" field.
  DocumentReference? _hiveChatRef;
  DocumentReference? get hiveChatRef => _hiveChatRef;
  set hiveChatRef(DocumentReference? val) => _hiveChatRef = val;

  bool hasHiveChatRef() => _hiveChatRef != null;

  // "lastMsgTime" field.
  DateTime? _lastMsgTime;
  DateTime? get lastMsgTime => _lastMsgTime;
  set lastMsgTime(DateTime? val) => _lastMsgTime = val;

  bool hasLastMsgTime() => _lastMsgTime != null;

  static AllChatsStruct fromMap(Map<String, dynamic> data) => AllChatsStruct(
        hiveName: data['hiveName'] as String?,
        authUserName: data['authUserName'] as String?,
        othUserName: data['othUserName'] as String?,
        isHiveChat: data['isHiveChat'] as bool?,
        chatRef: data['chatRef'] as DocumentReference?,
        hiveChatRef: data['hiveChatRef'] as DocumentReference?,
        lastMsgTime: data['lastMsgTime'] as DateTime?,
      );

  static AllChatsStruct? maybeFromMap(dynamic data) =>
      data is Map ? AllChatsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'hiveName': _hiveName,
        'authUserName': _authUserName,
        'othUserName': _othUserName,
        'isHiveChat': _isHiveChat,
        'chatRef': _chatRef,
        'hiveChatRef': _hiveChatRef,
        'lastMsgTime': _lastMsgTime,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'hiveName': serializeParam(
          _hiveName,
          ParamType.String,
        ),
        'authUserName': serializeParam(
          _authUserName,
          ParamType.String,
        ),
        'othUserName': serializeParam(
          _othUserName,
          ParamType.String,
        ),
        'isHiveChat': serializeParam(
          _isHiveChat,
          ParamType.bool,
        ),
        'chatRef': serializeParam(
          _chatRef,
          ParamType.DocumentReference,
        ),
        'hiveChatRef': serializeParam(
          _hiveChatRef,
          ParamType.DocumentReference,
        ),
        'lastMsgTime': serializeParam(
          _lastMsgTime,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static AllChatsStruct fromSerializableMap(Map<String, dynamic> data) =>
      AllChatsStruct(
        hiveName: deserializeParam(
          data['hiveName'],
          ParamType.String,
          false,
        ),
        authUserName: deserializeParam(
          data['authUserName'],
          ParamType.String,
          false,
        ),
        othUserName: deserializeParam(
          data['othUserName'],
          ParamType.String,
          false,
        ),
        isHiveChat: deserializeParam(
          data['isHiveChat'],
          ParamType.bool,
          false,
        ),
        chatRef: deserializeParam(
          data['chatRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['chat'],
        ),
        hiveChatRef: deserializeParam(
          data['hiveChatRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['hiveChat'],
        ),
        lastMsgTime: deserializeParam(
          data['lastMsgTime'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'AllChatsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AllChatsStruct &&
        hiveName == other.hiveName &&
        authUserName == other.authUserName &&
        othUserName == other.othUserName &&
        isHiveChat == other.isHiveChat &&
        chatRef == other.chatRef &&
        hiveChatRef == other.hiveChatRef &&
        lastMsgTime == other.lastMsgTime;
  }

  @override
  int get hashCode => const ListEquality().hash([
        hiveName,
        authUserName,
        othUserName,
        isHiveChat,
        chatRef,
        hiveChatRef,
        lastMsgTime
      ]);
}

AllChatsStruct createAllChatsStruct({
  String? hiveName,
  String? authUserName,
  String? othUserName,
  bool? isHiveChat,
  DocumentReference? chatRef,
  DocumentReference? hiveChatRef,
  DateTime? lastMsgTime,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AllChatsStruct(
      hiveName: hiveName,
      authUserName: authUserName,
      othUserName: othUserName,
      isHiveChat: isHiveChat,
      chatRef: chatRef,
      hiveChatRef: hiveChatRef,
      lastMsgTime: lastMsgTime,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AllChatsStruct? updateAllChatsStruct(
  AllChatsStruct? allChats, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    allChats
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAllChatsStructData(
  Map<String, dynamic> firestoreData,
  AllChatsStruct? allChats,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (allChats == null) {
    return;
  }
  if (allChats.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && allChats.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final allChatsData = getAllChatsFirestoreData(allChats, forFieldValue);
  final nestedData = allChatsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = allChats.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAllChatsFirestoreData(
  AllChatsStruct? allChats, [
  bool forFieldValue = false,
]) {
  if (allChats == null) {
    return {};
  }
  final firestoreData = mapToFirestore(allChats.toMap());

  // Add any Firestore field values
  allChats.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAllChatsListFirestoreData(
  List<AllChatsStruct>? allChatss,
) =>
    allChatss?.map((e) => getAllChatsFirestoreData(e, true)).toList() ?? [];
