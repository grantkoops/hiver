// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/cupertino.dart';

class SelectDurationWidget extends StatefulWidget {
  const SelectDurationWidget({
    Key? key,
    this.width,
    this.height,
    required this.initialDurationInMinutes,
    this.onTimeSelected,
  }) : super(key: key);

  final double? width;
  final double? height;

  /// The initial duration in total minutes.
  /// For example, 0 = "0 hour 0 min", 75 = "1 hour 15 min", etc.
  final int initialDurationInMinutes;

  /// A callback that is triggered when user taps "SET"
  /// returns the newly selected time (in minutes)
  final Future Function(String selectedHours, String selectedMinutes)?
      onTimeSelected;

  @override
  State<SelectDurationWidget> createState() => _SelectDurationWidgetState();
}

class _SelectDurationWidgetState extends State<SelectDurationWidget> {
  /// We'll track the currently selected hour and minute separately.
  /// Ranges: hour = 0..23, minute = 0..59.
  late int _selectedHour;
  late int _selectedMinute;

  @override
  void initState() {
    super.initState();

    // Convert total minutes into hour & minute, clamping if needed.
    _selectedHour = widget.initialDurationInMinutes ~/ 60;
    if (_selectedHour > 23) _selectedHour = 23;

    _selectedMinute = widget.initialDurationInMinutes % 60;
    if (_selectedMinute > 59) _selectedMinute = 59;
  }

  /// Opens a Dialog in the center of the screen with:
  /// 'Set Duration' Heading
  /// - Hours: 0..23 (no leading zero, no loop)
  /// - Minutes: 0..59 (no leading zero, no loop)
  /// Includes "RESET" and "SET" buttons with custom styling.
  Future<void> _openPicker() async {
    // Save the current values in local variables for the popup.
    final initHour = _selectedHour;
    final initMinute = _selectedMinute;

    // Temporary picks that the user scrolls to.
    int tempHour = initHour;
    int tempMinute = initMinute;

    // Show a dialog centered on screen
    final result = await showDialog<List<int>>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Center(
          // Use Material to allow styled text/buttons inside the dialog
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(20), // 20 px padding all around
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16), // 12 px corner radius
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // Wraps content vertically
                crossAxisAlignment: CrossAxisAlignment.start, // left-align
                children: [
                  // Heading "Set Duration"
                  Text(
                    'Set Duration',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Color(0xFF14181B), // #14181b
                    ),
                  ),

                  const SizedBox(height: 16),

                  // A fixed-height stack with one highlight bar in the center,
                  // and a row of hours/min pickers + labels on top.
                  SizedBox(
                    height: 100,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Highlight bar for the selected row
                        Container(
                          height: 32, // same as itemExtent
                          width: double.infinity,
                          color: const Color(0xFFE0E0E0), // Gray highlight
                        ),

                        // Row of hours + minutes pickers
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Hours picker
                            SizedBox(
                              /// height: 100,
                              width: 50,
                              child: CupertinoPicker(
                                backgroundColor: Colors.transparent,
                                selectionOverlay: const SizedBox(),
                                // removes default iOS highlight
                                scrollController: FixedExtentScrollController(
                                  initialItem: initHour,
                                ),
                                itemExtent: 32,
                                looping: false,
                                onSelectedItemChanged: (value) {
                                  tempHour = value;
                                },
                                children: List.generate(24, (index) {
                                  // e.g. "0", "1", ...
                                  return Center(
                                    child: Text(
                                      index.toString(),
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 20,
                                        color: Colors.black,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'hours',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 20),

                            // MINUTES picker
                            SizedBox(
                              ///height: 100,
                              width: 50,
                              child: CupertinoPicker(
                                backgroundColor: Colors.transparent,
                                selectionOverlay: const SizedBox(),
                                scrollController: FixedExtentScrollController(
                                  initialItem: initMinute,
                                ),
                                itemExtent: 32,
                                looping: false,
                                onSelectedItemChanged: (value) {
                                  tempMinute = value;
                                },
                                children: List.generate(60, (index) {
                                  // e.g. "0", "1", ...
                                  return Center(
                                    child: Text(
                                      index.toString(),
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 20,
                                        color: Colors.black,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'min',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Row of RESET and SET buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // RESET
                      TextButton(
                        onPressed: () {
                          final initialHour =
                              widget.initialDurationInMinutes ~/ 60;
                          final initialMin =
                              widget.initialDurationInMinutes % 60;
                          Navigator.pop(context, [initialHour, initialMin]);
                        },
                        style: TextButton.styleFrom(
                          // No fill color, just text
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          'RESET',
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w800, // Extra Bold
                            fontSize: 14,
                            color: Color(0xFFFBAE17), // #fbae17
                          ),
                        ),
                      ),

                      // SET
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, [tempHour, tempMinute]);
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFFBAE17),
                          padding: const EdgeInsets.all(5), // 5 px all sides
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8), // 8 px
                          ),
                        ),
                        child: const Text(
                          'SET',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w800, // Extra Bold
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    // If user confirmed a new time...
    if (result != null && result.length == 2) {
      setState(() {
        _selectedHour = result[0];
        _selectedMinute = result[1];
      });

      // If there's a callback, pass the new hour/min
      if (widget.onTimeSelected != null) {
        await widget.onTimeSelected!(
          _selectedHour.toString(),
          _selectedMinute.toString(),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show "X hours Y min" on the main widget
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: GestureDetector(
        onTap: _openPicker,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            '$_selectedHour hours $_selectedMinute min',
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
