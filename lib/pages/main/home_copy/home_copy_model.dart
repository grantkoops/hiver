import '/backend/backend.dart';
import '/components/loading_widget_widget.dart';
import '/components/reusable/nav_bar/nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_copy_widget.dart' show HomeCopyWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class HomeCopyModel extends FlutterFlowModel<HomeCopyWidget> {
  ///  Local state fields for this page.

  bool isSearching = false;

  List<HivesRecord> loadedHivesInRadius = [];
  void addToLoadedHivesInRadius(HivesRecord item) =>
      loadedHivesInRadius.add(item);
  void removeFromLoadedHivesInRadius(HivesRecord item) =>
      loadedHivesInRadius.remove(item);
  void removeAtIndexFromLoadedHivesInRadius(int index) =>
      loadedHivesInRadius.removeAt(index);
  void insertAtIndexInLoadedHivesInRadius(int index, HivesRecord item) =>
      loadedHivesInRadius.insert(index, item);
  void updateLoadedHivesInRadiusAtIndex(
          int index, Function(HivesRecord) updateFn) =>
      loadedHivesInRadius[index] = updateFn(loadedHivesInRadius[index]);

  LatLng? currentLoc;

  bool hasLocation = false;

  bool isLoadingNearby = false;

  int locRetries = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getHivesInRadius] action in homeCopy widget.
  List<HivesRecord>? hivesInRadius;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  List<HivesRecord> simpleSearchResults1 = [];
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  List<HivesRecord> simpleSearchResults2 = [];
  // Stores action output result for [Custom Action - getHivesInRadius] action in Column widget.
  List<HivesRecord>? hivesInRadiusRefresh;
  // Model for loadingWidget component.
  late LoadingWidgetModel loadingWidgetModel1;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, HivesRecord>? listViewPagingController4;
  Query? listViewPagingQuery4;
  List<StreamSubscription?> listViewStreamSubscriptions4 = [];

  // Model for loadingWidget component.
  late LoadingWidgetModel loadingWidgetModel2;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, HivesRecord>? listViewPagingController6;
  Query? listViewPagingQuery6;
  List<StreamSubscription?> listViewStreamSubscriptions6 = [];

  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    loadingWidgetModel1 = createModel(context, () => LoadingWidgetModel());
    loadingWidgetModel2 = createModel(context, () => LoadingWidgetModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    loadingWidgetModel1.dispose();
    listViewStreamSubscriptions4.forEach((s) => s?.cancel());
    listViewPagingController4?.dispose();

    loadingWidgetModel2.dispose();
    listViewStreamSubscriptions6.forEach((s) => s?.cancel());
    listViewPagingController6?.dispose();

    navBarModel.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, HivesRecord> setListViewController4(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController4 ??= _createListViewController4(query, parent);
    if (listViewPagingQuery4 != query) {
      listViewPagingQuery4 = query;
      listViewPagingController4?.refresh();
    }
    return listViewPagingController4!;
  }

  PagingController<DocumentSnapshot?, HivesRecord> _createListViewController4(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, HivesRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryHivesRecordPage(
          queryBuilder: (_) => listViewPagingQuery4 ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions4,
          controller: controller,
          pageSize: 10,
          isStream: true,
        ),
      );
  }

  PagingController<DocumentSnapshot?, HivesRecord> setListViewController6(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController6 ??= _createListViewController6(query, parent);
    if (listViewPagingQuery6 != query) {
      listViewPagingQuery6 = query;
      listViewPagingController6?.refresh();
    }
    return listViewPagingController6!;
  }

  PagingController<DocumentSnapshot?, HivesRecord> _createListViewController6(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, HivesRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryHivesRecordPage(
          queryBuilder: (_) => listViewPagingQuery6 ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions6,
          controller: controller,
          pageSize: 10,
          isStream: true,
        ),
      );
  }
}
