import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HiveChatRecord extends FirestoreRecord {
  HiveChatRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userAuth" field.
  DocumentReference? _userAuth;
  DocumentReference? get userAuth => _userAuth;
  bool hasUserAuth() => _userAuth != null;

  // "userOther" field.
  List<DocumentReference>? _userOther;
  List<DocumentReference> get userOther => _userOther ?? const [];
  bool hasUserOther() => _userOther != null;

  // "lastMessage" field.
  String? _lastMessage;
  String get lastMessage => _lastMessage ?? '';
  bool hasLastMessage() => _lastMessage != null;

  // "messageTime" field.
  DateTime? _messageTime;
  DateTime? get messageTime => _messageTime;
  bool hasMessageTime() => _messageTime != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "seenAuth" field.
  DocumentReference? _seenAuth;
  DocumentReference? get seenAuth => _seenAuth;
  bool hasSeenAuth() => _seenAuth != null;

  // "seenBol" field.
  bool? _seenBol;
  bool get seenBol => _seenBol ?? false;
  bool hasSeenBol() => _seenBol != null;

  // "chatName" field.
  String? _chatName;
  String get chatName => _chatName ?? '';
  bool hasChatName() => _chatName != null;

  // "chatImage" field.
  String? _chatImage;
  String get chatImage => _chatImage ?? '';
  bool hasChatImage() => _chatImage != null;

  // "associatedHive" field.
  DocumentReference? _associatedHive;
  DocumentReference? get associatedHive => _associatedHive;
  bool hasAssociatedHive() => _associatedHive != null;

  // "isAssociatedToHive" field.
  bool? _isAssociatedToHive;
  bool get isAssociatedToHive => _isAssociatedToHive ?? false;
  bool hasIsAssociatedToHive() => _isAssociatedToHive != null;

  // "hiveCount" field.
  int? _hiveCount;
  int get hiveCount => _hiveCount ?? 0;
  bool hasHiveCount() => _hiveCount != null;

  // "buzzCount" field.
  int? _buzzCount;
  int get buzzCount => _buzzCount ?? 0;
  bool hasBuzzCount() => _buzzCount != null;

  void _initializeFields() {
    _userAuth = snapshotData['userAuth'] as DocumentReference?;
    _userOther = getDataList(snapshotData['userOther']);
    _lastMessage = snapshotData['lastMessage'] as String?;
    _messageTime = snapshotData['messageTime'] as DateTime?;
    _user = snapshotData['user'] as DocumentReference?;
    _seenAuth = snapshotData['seenAuth'] as DocumentReference?;
    _seenBol = snapshotData['seenBol'] as bool?;
    _chatName = snapshotData['chatName'] as String?;
    _chatImage = snapshotData['chatImage'] as String?;
    _associatedHive = snapshotData['associatedHive'] as DocumentReference?;
    _isAssociatedToHive = snapshotData['isAssociatedToHive'] as bool?;
    _hiveCount = castToType<int>(snapshotData['hiveCount']);
    _buzzCount = castToType<int>(snapshotData['buzzCount']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('hiveChat');

  static Stream<HiveChatRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HiveChatRecord.fromSnapshot(s));

  static Future<HiveChatRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HiveChatRecord.fromSnapshot(s));

  static HiveChatRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HiveChatRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HiveChatRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HiveChatRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HiveChatRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HiveChatRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createHiveChatRecordData({
  DocumentReference? userAuth,
  String? lastMessage,
  DateTime? messageTime,
  DocumentReference? user,
  DocumentReference? seenAuth,
  bool? seenBol,
  String? chatName,
  String? chatImage,
  DocumentReference? associatedHive,
  bool? isAssociatedToHive,
  int? hiveCount,
  int? buzzCount,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userAuth': userAuth,
      'lastMessage': lastMessage,
      'messageTime': messageTime,
      'user': user,
      'seenAuth': seenAuth,
      'seenBol': seenBol,
      'chatName': chatName,
      'chatImage': chatImage,
      'associatedHive': associatedHive,
      'isAssociatedToHive': isAssociatedToHive,
      'hiveCount': hiveCount,
      'buzzCount': buzzCount,
    }.withoutNulls,
  );

  return firestoreData;
}

class HiveChatRecordDocumentEquality implements Equality<HiveChatRecord> {
  const HiveChatRecordDocumentEquality();

  @override
  bool equals(HiveChatRecord? e1, HiveChatRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userAuth == e2?.userAuth &&
        listEquality.equals(e1?.userOther, e2?.userOther) &&
        e1?.lastMessage == e2?.lastMessage &&
        e1?.messageTime == e2?.messageTime &&
        e1?.user == e2?.user &&
        e1?.seenAuth == e2?.seenAuth &&
        e1?.seenBol == e2?.seenBol &&
        e1?.chatName == e2?.chatName &&
        e1?.chatImage == e2?.chatImage &&
        e1?.associatedHive == e2?.associatedHive &&
        e1?.isAssociatedToHive == e2?.isAssociatedToHive &&
        e1?.hiveCount == e2?.hiveCount &&
        e1?.buzzCount == e2?.buzzCount;
  }

  @override
  int hash(HiveChatRecord? e) => const ListEquality().hash([
        e?.userAuth,
        e?.userOther,
        e?.lastMessage,
        e?.messageTime,
        e?.user,
        e?.seenAuth,
        e?.seenBol,
        e?.chatName,
        e?.chatImage,
        e?.associatedHive,
        e?.isAssociatedToHive,
        e?.hiveCount,
        e?.buzzCount
      ]);

  @override
  bool isValidKey(Object? o) => o is HiveChatRecord;
}
