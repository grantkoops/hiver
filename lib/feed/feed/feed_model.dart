import '/backend/backend.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/components/reusable/no_buzz/no_buzz_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'feed_widget.dart' show FeedWidget;
import 'package:flutter/material.dart';

class FeedModel extends FlutterFlowModel<FeedWidget> {
  ///  Local state fields for this page.

  bool searchSelected = true;

  String tabSelected = 'All';

  List<FeedRecord> listHivesDoc = [];
  void addToListHivesDoc(FeedRecord item) => listHivesDoc.add(item);
  void removeFromListHivesDoc(FeedRecord item) => listHivesDoc.remove(item);
  void removeAtIndexFromListHivesDoc(int index) => listHivesDoc.removeAt(index);
  void insertAtIndexInListHivesDoc(int index, FeedRecord item) =>
      listHivesDoc.insert(index, item);
  void updateListHivesDocAtIndex(int index, Function(FeedRecord) updateFn) =>
      listHivesDoc[index] = updateFn(listHivesDoc[index]);

  List<FeedRecord> listConnectionsBuzzDoc = [];
  void addToListConnectionsBuzzDoc(FeedRecord item) =>
      listConnectionsBuzzDoc.add(item);
  void removeFromListConnectionsBuzzDoc(FeedRecord item) =>
      listConnectionsBuzzDoc.remove(item);
  void removeAtIndexFromListConnectionsBuzzDoc(int index) =>
      listConnectionsBuzzDoc.removeAt(index);
  void insertAtIndexInListConnectionsBuzzDoc(int index, FeedRecord item) =>
      listConnectionsBuzzDoc.insert(index, item);
  void updateListConnectionsBuzzDocAtIndex(
          int index, Function(FeedRecord) updateFn) =>
      listConnectionsBuzzDoc[index] = updateFn(listConnectionsBuzzDoc[index]);

  List<FeedRecord> listAllBuzzDocs = [];
  void addToListAllBuzzDocs(FeedRecord item) => listAllBuzzDocs.add(item);
  void removeFromListAllBuzzDocs(FeedRecord item) =>
      listAllBuzzDocs.remove(item);
  void removeAtIndexFromListAllBuzzDocs(int index) =>
      listAllBuzzDocs.removeAt(index);
  void insertAtIndexInListAllBuzzDocs(int index, FeedRecord item) =>
      listAllBuzzDocs.insert(index, item);
  void updateListAllBuzzDocsAtIndex(int index, Function(FeedRecord) updateFn) =>
      listAllBuzzDocs[index] = updateFn(listAllBuzzDocs[index]);

  List<UsersRecord> userConnections = [];
  void addToUserConnections(UsersRecord item) => userConnections.add(item);
  void removeFromUserConnections(UsersRecord item) =>
      userConnections.remove(item);
  void removeAtIndexFromUserConnections(int index) =>
      userConnections.removeAt(index);
  void insertAtIndexInUserConnections(int index, UsersRecord item) =>
      userConnections.insert(index, item);
  void updateUserConnectionsAtIndex(
          int index, Function(UsersRecord) updateFn) =>
      userConnections[index] = updateFn(userConnections[index]);

  List<FeedRecord> connectionSearchList = [];
  void addToConnectionSearchList(FeedRecord item) =>
      connectionSearchList.add(item);
  void removeFromConnectionSearchList(FeedRecord item) =>
      connectionSearchList.remove(item);
  void removeAtIndexFromConnectionSearchList(int index) =>
      connectionSearchList.removeAt(index);
  void insertAtIndexInConnectionSearchList(int index, FeedRecord item) =>
      connectionSearchList.insert(index, item);
  void updateConnectionSearchListAtIndex(
          int index, Function(FeedRecord) updateFn) =>
      connectionSearchList[index] = updateFn(connectionSearchList[index]);

  List<FeedRecord> allSearchList = [];
  void addToAllSearchList(FeedRecord item) => allSearchList.add(item);
  void removeFromAllSearchList(FeedRecord item) => allSearchList.remove(item);
  void removeAtIndexFromAllSearchList(int index) =>
      allSearchList.removeAt(index);
  void insertAtIndexInAllSearchList(int index, FeedRecord item) =>
      allSearchList.insert(index, item);
  void updateAllSearchListAtIndex(int index, Function(FeedRecord) updateFn) =>
      allSearchList[index] = updateFn(allSearchList[index]);

  List<FeedRecord> hiveSearchList = [];
  void addToHiveSearchList(FeedRecord item) => hiveSearchList.add(item);
  void removeFromHiveSearchList(FeedRecord item) => hiveSearchList.remove(item);
  void removeAtIndexFromHiveSearchList(int index) =>
      hiveSearchList.removeAt(index);
  void insertAtIndexInHiveSearchList(int index, FeedRecord item) =>
      hiveSearchList.insert(index, item);
  void updateHiveSearchListAtIndex(int index, Function(FeedRecord) updateFn) =>
      hiveSearchList[index] = updateFn(hiveSearchList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in feed widget.
  List<FeedRecord>? buzzList1;
  // Stores action output result for [Backend Call - Read Document] action in feed widget.
  UsersRecord? currentUserDoc;
  // Stores action output result for [Backend Call - Read Document] action in feed widget.
  UsersRecord? connectionDoc;
  // Stores action output result for [Backend Call - Read Document] action in feed widget.
  UsersRecord? businessFollowersDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in feed widget.
  List<FeedRecord>? buzzList2;
  // Stores action output result for [Firestore Query - Query a collection] action in feed widget.
  List<FeedRecord>? buzzList3;
  // Stores action output result for [Firestore Query - Query a collection] action in feed widget.
  List<FeedRecord>? feedCollection;
  // Stores action output result for [Firestore Query - Query a collection] action in feed widget.
  List<CommentsRecord>? totalComm;
  // State field(s) for ConnectionsSearchBar widget.
  FocusNode? connectionsSearchBarFocusNode;
  TextEditingController? connectionsSearchBarTextController;
  String? Function(BuildContext, String?)?
      connectionsSearchBarTextControllerValidator;
  // Stores action output result for [Backend Call - Read Document] action in ConnectionsSearchBar widget.
  UsersRecord? eachUserConnection;
  // Stores action output result for [Firestore Query - Query a collection] action in ConnectionsSearchBar widget.
  List<FeedRecord>? allConnectionFeeds;
  List<FeedRecord> simpleSearchResults1 = [];
  // State field(s) for HivesSearchBar widget.
  FocusNode? hivesSearchBarFocusNode;
  TextEditingController? hivesSearchBarTextController;
  String? Function(BuildContext, String?)?
      hivesSearchBarTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in HivesSearchBar widget.
  List<FeedRecord>? allHiveFeeds;
  List<FeedRecord> simpleSearchResults2 = [];
  // State field(s) for AllSearchBar widget.
  FocusNode? allSearchBarFocusNode;
  TextEditingController? allSearchBarTextController;
  String? Function(BuildContext, String?)? allSearchBarTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in AllSearchBar widget.
  List<FeedRecord>? allFeeds;
  List<FeedRecord> simpleSearchResults3 = [];
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? allBuzzDocs;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? creatorDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat1;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef1;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel1;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat2;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef2;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel2;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat3;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef3;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel3;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat4;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef4;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel4;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat5;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef5;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel5;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? msgOwnerChat6;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? chatRef6;
  // Model for noBuzz component.
  late NoBuzzModel noBuzzModel6;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    noBuzzModel1 = createModel(context, () => NoBuzzModel());
    noBuzzModel2 = createModel(context, () => NoBuzzModel());
    noBuzzModel3 = createModel(context, () => NoBuzzModel());
    noBuzzModel4 = createModel(context, () => NoBuzzModel());
    noBuzzModel5 = createModel(context, () => NoBuzzModel());
    noBuzzModel6 = createModel(context, () => NoBuzzModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    connectionsSearchBarFocusNode?.dispose();
    connectionsSearchBarTextController?.dispose();

    hivesSearchBarFocusNode?.dispose();
    hivesSearchBarTextController?.dispose();

    allSearchBarFocusNode?.dispose();
    allSearchBarTextController?.dispose();

    noBuzzModel1.dispose();
    noBuzzModel2.dispose();
    noBuzzModel3.dispose();
    noBuzzModel4.dispose();
    noBuzzModel5.dispose();
    noBuzzModel6.dispose();
    navBarModel.dispose();
  }
}
