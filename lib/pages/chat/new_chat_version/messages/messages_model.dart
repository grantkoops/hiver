import '/backend/backend.dart';
import '/components/reusable/no_hive_messages/no_hive_messages_widget.dart';
import '/components/reusable/no_messages/no_messages_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'messages_widget.dart' show MessagesWidget;
import 'package:flutter/material.dart';

class MessagesModel extends FlutterFlowModel<MessagesWidget> {
  ///  Local state fields for this page.

  bool allSelected = true;

  bool peopleSelected = true;

  bool hivesSelected = true;

  bool searchSelected = true;

  List<AllChatsStruct> allChatDocs = [];
  void addToAllChatDocs(AllChatsStruct item) => allChatDocs.add(item);
  void removeFromAllChatDocs(AllChatsStruct item) => allChatDocs.remove(item);
  void removeAtIndexFromAllChatDocs(int index) => allChatDocs.removeAt(index);
  void insertAtIndexInAllChatDocs(int index, AllChatsStruct item) =>
      allChatDocs.insert(index, item);
  void updateAllChatDocsAtIndex(int index, Function(AllChatsStruct) updateFn) =>
      allChatDocs[index] = updateFn(allChatDocs[index]);

  int index = 0;

  List<AllChatsStruct> filteredList = [];
  void addToFilteredList(AllChatsStruct item) => filteredList.add(item);
  void removeFromFilteredList(AllChatsStruct item) => filteredList.remove(item);
  void removeAtIndexFromFilteredList(int index) => filteredList.removeAt(index);
  void insertAtIndexInFilteredList(int index, AllChatsStruct item) =>
      filteredList.insert(index, item);
  void updateFilteredListAtIndex(
          int index, Function(AllChatsStruct) updateFn) =>
      filteredList[index] = updateFn(filteredList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in messages widget.
  List<HiveChatRecord>? allHiveChats;
  // Stores action output result for [Firestore Query - Query a collection] action in messages widget.
  List<ChatRecord>? allChats;
  // Stores action output result for [Custom Action - generateAllChatsList] action in messages widget.
  List<AllChatsStruct>? generatedAllChats;
  // Stores action output result for [Firestore Query - Query a collection] action in messages widget.
  List<HiveChatRecord>? allHiveChatsR;
  // Stores action output result for [Firestore Query - Query a collection] action in messages widget.
  List<ChatRecord>? allChatsR;
  // Stores action output result for [Custom Action - generateAllChatsList] action in messages widget.
  List<AllChatsStruct>? generatedAllChatsR;
  // State field(s) for PeopleSearch widget.
  FocusNode? peopleSearchFocusNode;
  TextEditingController? peopleSearchTextController;
  String? Function(BuildContext, String?)? peopleSearchTextControllerValidator;
  List<ChatRecord> simpleSearchResults1 = [];
  // State field(s) for HiveSearch widget.
  FocusNode? hiveSearchFocusNode;
  TextEditingController? hiveSearchTextController;
  String? Function(BuildContext, String?)? hiveSearchTextControllerValidator;
  List<HiveChatRecord> simpleSearchResults2 = [];
  // State field(s) for AllSearch widget.
  FocusNode? allSearchFocusNode;
  TextEditingController? allSearchTextController;
  String? Function(BuildContext, String?)? allSearchTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in UpdateAllChatUserNames widget.
  List<ChatRecord>? allChatDOcCorrection;
  // Stores action output result for [Firestore Query - Query a collection] action in UpdateAllChatUserNames widget.
  UsersRecord? allAuthUserDocs;
  // Stores action output result for [Firestore Query - Query a collection] action in UpdateAllChatUserNames widget.
  UsersRecord? allOtherUserDocs;
  // Model for noHiveMessages component.
  late NoHiveMessagesModel noHiveMessagesModel1;
  // Model for noMessages component.
  late NoMessagesModel noMessagesModel1;
  // Model for noMessages component.
  late NoMessagesModel noMessagesModel2;
  // Model for noHiveMessages component.
  late NoHiveMessagesModel noHiveMessagesModel2;
  // Model for noMessages component.
  late NoMessagesModel noMessagesModel3;
  // Model for noMessages component.
  late NoMessagesModel noMessagesModel4;

  @override
  void initState(BuildContext context) {
    noHiveMessagesModel1 = createModel(context, () => NoHiveMessagesModel());
    noMessagesModel1 = createModel(context, () => NoMessagesModel());
    noMessagesModel2 = createModel(context, () => NoMessagesModel());
    noHiveMessagesModel2 = createModel(context, () => NoHiveMessagesModel());
    noMessagesModel3 = createModel(context, () => NoMessagesModel());
    noMessagesModel4 = createModel(context, () => NoMessagesModel());
  }

  @override
  void dispose() {
    peopleSearchFocusNode?.dispose();
    peopleSearchTextController?.dispose();

    hiveSearchFocusNode?.dispose();
    hiveSearchTextController?.dispose();

    allSearchFocusNode?.dispose();
    allSearchTextController?.dispose();

    noHiveMessagesModel1.dispose();
    noMessagesModel1.dispose();
    noMessagesModel2.dispose();
    noHiveMessagesModel2.dispose();
    noMessagesModel3.dispose();
    noMessagesModel4.dispose();
  }
}
