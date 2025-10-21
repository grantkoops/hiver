import '/backend/backend.dart';
import '/components/reusable/no_group_hive_messages/no_group_hive_messages_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'hive_chat_details_widget.dart' show HiveChatDetailsWidget;
import 'package:flutter/material.dart';

class HiveChatDetailsModel extends FlutterFlowModel<HiveChatDetailsWidget> {
  ///  Local state fields for this page.

  bool changePic = false;

  String selection = 'N/A';

  String? chatPhoto;

  int currentHiveDocs = 0;

  int currentBuzzDocs = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in hiveChatDetails widget.
  List<HivesRecord>? readHiveDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in hiveChatDetails widget.
  List<FeedRecord>? readBuzzDoc;
  // Stores action output result for [Backend Call - Read Document] action in hiveChatDetails widget.
  HiveChatRecord? readGroupDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<FeedRecord>? allFeedDoc;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HivesRecord? hiveDocREAD;
  bool isDataUploading_uploadGroupPhoto = false;
  FFUploadedFile uploadedLocalFile_uploadGroupPhoto =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadGroupPhoto = '';

  // Model for noGroupHiveMessages component.
  late NoGroupHiveMessagesModel noGroupHiveMessagesModel;

  @override
  void initState(BuildContext context) {
    noGroupHiveMessagesModel =
        createModel(context, () => NoGroupHiveMessagesModel());
  }

  @override
  void dispose() {
    noGroupHiveMessagesModel.dispose();
  }
}
