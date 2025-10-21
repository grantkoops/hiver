import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detail_hive_preview_widget.dart' show DetailHivePreviewWidget;
import 'package:flutter/material.dart';

class DetailHivePreviewModel extends FlutterFlowModel<DetailHivePreviewWidget> {
  ///  Local state fields for this page.

  String selectedImage = 'https://picsum.photos/seed/39/600';

  List<String> hivePhotos = [];
  void addToHivePhotos(String item) => hivePhotos.add(item);
  void removeFromHivePhotos(String item) => hivePhotos.remove(item);
  void removeAtIndexFromHivePhotos(int index) => hivePhotos.removeAt(index);
  void insertAtIndexInHivePhotos(int index, String item) =>
      hivePhotos.insert(index, item);
  void updateHivePhotosAtIndex(int index, Function(String) updateFn) =>
      hivePhotos[index] = updateFn(hivePhotos[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - generateGeohash] action in Button widget.
  String? geohash;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  HivesRecord? hive;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  HiveChatRecord? readGroupDoc;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<UsersRecord>? postUserConnections;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
