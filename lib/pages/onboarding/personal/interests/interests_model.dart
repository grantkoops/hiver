import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'interests_widget.dart' show InterestsWidget;
import 'package:flutter/material.dart';

class InterestsModel extends FlutterFlowModel<InterestsWidget> {
  ///  Local state fields for this page.

  int? interestCount = 0;

  List<String> selectedInterests = [];
  void addToSelectedInterests(String item) => selectedInterests.add(item);
  void removeFromSelectedInterests(String item) =>
      selectedInterests.remove(item);
  void removeAtIndexFromSelectedInterests(int index) =>
      selectedInterests.removeAt(index);
  void insertAtIndexInSelectedInterests(int index, String item) =>
      selectedInterests.insert(index, item);
  void updateSelectedInterestsAtIndex(int index, Function(String) updateFn) =>
      selectedInterests[index] = updateFn(selectedInterests[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
