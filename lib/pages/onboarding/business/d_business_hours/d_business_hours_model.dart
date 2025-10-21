import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'd_business_hours_widget.dart' show DBusinessHoursWidget;
import 'package:flutter/material.dart';

class DBusinessHoursModel extends FlutterFlowModel<DBusinessHoursWidget> {
  ///  Local state fields for this page.

  List<bool> daysOpen = [false, false, false, false, false, false, false];
  void addToDaysOpen(bool item) => daysOpen.add(item);
  void removeFromDaysOpen(bool item) => daysOpen.remove(item);
  void removeAtIndexFromDaysOpen(int index) => daysOpen.removeAt(index);
  void insertAtIndexInDaysOpen(int index, bool item) =>
      daysOpen.insert(index, item);
  void updateDaysOpenAtIndex(int index, Function(bool) updateFn) =>
      daysOpen[index] = updateFn(daysOpen[index]);

  List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
  ];
  void addToDays(String item) => days.add(item);
  void removeFromDays(String item) => days.remove(item);
  void removeAtIndexFromDays(int index) => days.removeAt(index);
  void insertAtIndexInDays(int index, String item) => days.insert(index, item);
  void updateDaysAtIndex(int index, Function(String) updateFn) =>
      days[index] = updateFn(days[index]);

  DateTime? startTime;

  DateTime? endTime;

  bool isSameTimeEveryday = true;

  DateTime? mondayStartTime;

  DateTime? mondayEndTime;

  DateTime? tuesdayStartTime;

  DateTime? tuesdayEndTime;

  DateTime? wednesdayStartTime;

  DateTime? wednesdayEndTime;

  DateTime? thursdayStartTime;

  DateTime? thursdayEndTime;

  DateTime? fridayStartTime;

  DateTime? fridayEndTime;

  DateTime? saturdayStartTime;

  DateTime? saturdayEndTime;

  DateTime? sundayStartTime;

  DateTime? sundayEndTime;

  List<BusinessHoursStruct> businessHours = [];
  void addToBusinessHours(BusinessHoursStruct item) => businessHours.add(item);
  void removeFromBusinessHours(BusinessHoursStruct item) =>
      businessHours.remove(item);
  void removeAtIndexFromBusinessHours(int index) =>
      businessHours.removeAt(index);
  void insertAtIndexInBusinessHours(int index, BusinessHoursStruct item) =>
      businessHours.insert(index, item);
  void updateBusinessHoursAtIndex(
          int index, Function(BusinessHoursStruct) updateFn) =>
      businessHours[index] = updateFn(businessHours[index]);

  BusinessHoursStruct? businessHoursItem;
  void updateBusinessHoursItemStruct(Function(BusinessHoursStruct) updateFn) {
    updateFn(businessHoursItem ??= BusinessHoursStruct());
  }

  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  bool? checkboxValue1;
  // State field(s) for Checkbox widget.
  bool? checkboxValue2;
  // State field(s) for Checkbox widget.
  bool? checkboxValue3;
  // State field(s) for Checkbox widget.
  bool? checkboxValue4;
  // State field(s) for Checkbox widget.
  bool? checkboxValue5;
  // State field(s) for Checkbox widget.
  bool? checkboxValue6;
  // State field(s) for Checkbox widget.
  bool? checkboxValue7;
  DateTime? datePicked1;
  DateTime? datePicked2;
  DateTime? datePicked3;
  DateTime? datePicked4;
  DateTime? datePicked5;
  DateTime? datePicked6;
  DateTime? datePicked7;
  DateTime? datePicked8;
  DateTime? datePicked9;
  DateTime? datePicked10;
  DateTime? datePicked11;
  DateTime? datePicked12;
  DateTime? datePicked13;
  DateTime? datePicked14;
  DateTime? datePicked15;
  DateTime? datePicked16;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
