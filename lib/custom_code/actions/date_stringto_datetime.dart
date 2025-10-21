// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<DateTime?> dateStringtoDatetime(
  String year,
  String month,
  String day,
) async {
  const Map<String, int> monthMap = {
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };

  try {
    // Normalize month input
    int? monthNumber = monthMap[month.trim().toLowerCase()];
    if (monthNumber == null) {
      throw FormatException('Invalid month: $month');
    }

    // Ensure day and year are numeric and valid
    int parsedYear = int.parse(year);
    int parsedDay = int.parse(day);

    if (parsedYear <= 0) {
      throw FormatException('Invalid year: $year');
    }

    if (parsedDay < 1 || parsedDay > 31) {
      throw FormatException('Invalid day: $day');
    }

    // Format month and day
    String formattedMonth = monthNumber.toString().padLeft(2, '0');
    String formattedDay = parsedDay.toString().padLeft(2, '0');

    // Construct ISO 8601 date string
    String dateString = '$parsedYear-$formattedMonth-$formattedDay';

    // Parse the date string
    DateTime? dateTime = DateTime.tryParse(dateString);
    if (dateTime == null) {
      throw FormatException('Failed to parse date: $dateString');
    }

    return dateTime;
  } catch (e) {
    print('Error parsing date string: $e');
    return null;
  }
}
