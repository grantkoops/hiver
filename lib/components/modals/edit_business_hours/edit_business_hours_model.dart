import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'edit_business_hours_widget.dart' show EditBusinessHoursWidget;
import 'package:flutter/material.dart';

class EditBusinessHoursModel extends FlutterFlowModel<EditBusinessHoursWidget> {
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

  List<BusinessHoursStruct> incomingBusinessHours = [];
  void addToIncomingBusinessHours(BusinessHoursStruct item) =>
      incomingBusinessHours.add(item);
  void removeFromIncomingBusinessHours(BusinessHoursStruct item) =>
      incomingBusinessHours.remove(item);
  void removeAtIndexFromIncomingBusinessHours(int index) =>
      incomingBusinessHours.removeAt(index);
  void insertAtIndexInIncomingBusinessHours(
          int index, BusinessHoursStruct item) =>
      incomingBusinessHours.insert(index, item);
  void updateIncomingBusinessHoursAtIndex(
          int index, Function(BusinessHoursStruct) updateFn) =>
      incomingBusinessHours[index] = updateFn(incomingBusinessHours[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  Map<BusinessHoursStruct, bool> checkboxValueMap = {};
  List<BusinessHoursStruct> get checkboxCheckedItems =>
      checkboxValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

  DateTime? datePicked1;
  DateTime? datePicked2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
