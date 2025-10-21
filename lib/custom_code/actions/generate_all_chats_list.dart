// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!

Future<List<AllChatsStruct>> generateAllChatsList(
  List<ChatRecord> chatDocs,
  List<HiveChatRecord> hiveChatDocs,
) async {
  final List<AllChatsStruct> combinedList = [];

  for (final chat in chatDocs) {
    combinedList.add(AllChatsStruct(
      isHiveChat: false,
      lastMsgTime: chat.messageTime ?? DateTime.now(),
      authUserName: chat.authUserName ?? '',
      othUserName: chat.otherUserName ?? '',
      chatRef: chat.reference,
      hiveChatRef: null,
      hiveName: '',
    ));
  }

  for (final hiveChat in hiveChatDocs) {
    combinedList.add(AllChatsStruct(
      isHiveChat: true,
      lastMsgTime: hiveChat.messageTime ?? DateTime.now(),
      authUserName: '',
      othUserName: '',
      chatRef: null,
      hiveChatRef: hiveChat.reference,
      hiveName: hiveChat.chatName ?? '',
    ));
  }

  combinedList.sort((a, b) {
    final aTime = a.lastMsgTime ?? DateTime(1970);
    final bTime = b.lastMsgTime ?? DateTime(1970);
    return bTime.compareTo(aTime); // descending
  });

  return combinedList;
}
