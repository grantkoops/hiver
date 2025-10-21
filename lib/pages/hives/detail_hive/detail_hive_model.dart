import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detail_hive_widget.dart' show DetailHiveWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class DetailHiveModel extends FlutterFlowModel<DetailHiveWidget> {
  ///  Local state fields for this page.

  bool currentUserJoinedHive = false;

  int loopingVar = 0;

  String selectedImage = 'https://picsum.photos/seed/171/600';

  List<UsersRecord> validRSVPs = [];
  void addToValidRSVPs(UsersRecord item) => validRSVPs.add(item);
  void removeFromValidRSVPs(UsersRecord item) => validRSVPs.remove(item);
  void removeAtIndexFromValidRSVPs(int index) => validRSVPs.removeAt(index);
  void insertAtIndexInValidRSVPs(int index, UsersRecord item) =>
      validRSVPs.insert(index, item);
  void updateValidRSVPsAtIndex(int index, Function(UsersRecord) updateFn) =>
      validRSVPs[index] = updateFn(validRSVPs[index]);

  int? currentImageIndex = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in detailHive widget.
  HivesRecord? queriedhive;
  // Stores action output result for [Firestore Query - Query a collection] action in detailHive widget.
  List<UsersRecord>? initialRSVPUsers;
  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController;
  int carouselCurrentIndex = 0;

  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  List<ChatRecord>? chatQuery;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ChatRecord? createdChat;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
