import '/backend/backend.dart';
import '/components/reusable/no_comments/no_comments_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'comment_widget.dart' show CommentWidget;
import 'package:flutter/material.dart';

class CommentModel extends FlutterFlowModel<CommentWidget> {
  ///  Local state fields for this component.

  bool canSend = true;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in comment widget.
  List<CommentsRecord>? commentDocs;
  // Model for noComments component.
  late NoCommentsModel noCommentsModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Custom Action - checkSpace] action in TextField widget.
  String? msgTxt;
  // Stores action output result for [Custom Action - checkSpace] action in TextField widget.
  String? msgTxtCopy;
  // Stores action output result for [Backend Call - Create Document] action in TextField widget.
  CommentsRecord? sendMsgCopy;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  CommentsRecord? sendMsg;

  @override
  void initState(BuildContext context) {
    noCommentsModel = createModel(context, () => NoCommentsModel());
  }

  @override
  void dispose() {
    noCommentsModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
