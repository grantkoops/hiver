import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'e1_tell_us_about_your_business_widget.dart'
    show E1TellUsAboutYourBusinessWidget;
import 'package:flutter/material.dart';

class E1TellUsAboutYourBusinessModel
    extends FlutterFlowModel<E1TellUsAboutYourBusinessWidget> {
  ///  Local state fields for this page.

  bool freeWifi = false;

  bool freeParking = false;

  bool adaAccessible = false;

  bool restrooms = false;

  bool acHeating = false;

  bool outdoorSeating = false;

  bool indoorSeating = false;

  bool foodAvailable = false;

  bool beverages = false;

  bool alcohol = false;

  bool music = false;

  bool tvScreens = false;

  bool takeout = false;

  bool security = false;

  bool catering = false;

  List<String> customOfferings = [];
  void addToCustomOfferings(String item) => customOfferings.add(item);
  void removeFromCustomOfferings(String item) => customOfferings.remove(item);
  void removeAtIndexFromCustomOfferings(int index) =>
      customOfferings.removeAt(index);
  void insertAtIndexInCustomOfferings(int index, String item) =>
      customOfferings.insert(index, item);
  void updateCustomOfferingsAtIndex(int index, Function(String) updateFn) =>
      customOfferings[index] = updateFn(customOfferings[index]);

  List<String> offeringsList = [];
  void addToOfferingsList(String item) => offeringsList.add(item);
  void removeFromOfferingsList(String item) => offeringsList.remove(item);
  void removeAtIndexFromOfferingsList(int index) =>
      offeringsList.removeAt(index);
  void insertAtIndexInOfferingsList(int index, String item) =>
      offeringsList.insert(index, item);
  void updateOfferingsListAtIndex(int index, Function(String) updateFn) =>
      offeringsList[index] = updateFn(offeringsList[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Bottom Sheet - e2_addMore] action in Container widget.
  String? offering;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
