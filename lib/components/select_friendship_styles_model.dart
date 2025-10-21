import '/flutter_flow/flutter_flow_util.dart';
import 'select_friendship_styles_widget.dart' show SelectFriendshipStylesWidget;
import 'package:flutter/material.dart';

class SelectFriendshipStylesModel
    extends FlutterFlowModel<SelectFriendshipStylesWidget> {
  ///  Local state fields for this component.

  List<String> selectedFriendshipStyles = [];
  void addToSelectedFriendshipStyles(String item) =>
      selectedFriendshipStyles.add(item);
  void removeFromSelectedFriendshipStyles(String item) =>
      selectedFriendshipStyles.remove(item);
  void removeAtIndexFromSelectedFriendshipStyles(int index) =>
      selectedFriendshipStyles.removeAt(index);
  void insertAtIndexInSelectedFriendshipStyles(int index, String item) =>
      selectedFriendshipStyles.insert(index, item);
  void updateSelectedFriendshipStylesAtIndex(
          int index, Function(String) updateFn) =>
      selectedFriendshipStyles[index] =
          updateFn(selectedFriendshipStyles[index]);

  bool changeWasMade = false;

  int index = 0;

  bool showErrorMessage = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
