import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

int countMutualFriends(
  List<String> currentUserConnections,
  List<String> otherUserConnections,
) {
  int count = 0;
  for (final friend in otherUserConnections) {
    if (currentUserConnections.contains(friend)) {
      count++;
    }
  }
  return count;
}

String usernameCapitalization(String username) {
  username = username.toLowerCase();
  return username;
}

List<DocumentReference> convertHiveIdsToReferences(
  List<String> ids,
  String collectionPath,
) {
  final references = <DocumentReference>[];

  for (final id in ids) {
    references
        .add(FirebaseFirestore.instance.collection(collectionPath).doc(id));
  }

  return references;
}

List<DocumentReference> convertChatIdsToReferences(
  List<String> ids,
  String collectionPath,
) {
  final references = <DocumentReference>[];

  for (final id in ids) {
    references
        .add(FirebaseFirestore.instance.collection(collectionPath).doc(id));
  }

  return references;
}

bool isMultiDay(
  DateTime startDateTime,
  DateTime endDateTime,
) {
  // takes two datetimes a returns true if it spans multiple days
  return startDateTime.day != endDateTime.day ||
      startDateTime.month != endDateTime.month ||
      startDateTime.year != endDateTime.year;
}

String getBusinessHours(List<BusinessHoursStruct> businessHours) {
  // takes in businessHours list, which includes isOpen boolean, day string, opentime datetime, closetime datetime and gets the current day hours and returns either "Open - closes at ..pm" or "Closed - opens at ..am"
  final now = DateTime.now();
  final currentDay = DateFormat('EEEE').format(now);
  final timeFormatter = DateFormat('h:mma');

  for (var hours in businessHours) {
    if (hours.day == currentDay) {
      final openTime = hours.openTime;
      final closeTime = hours.closeTime;

      if (hours.isOpen && openTime != null && closeTime != null) {
        // Check if now is between open and close times
        final openDateTime = DateTime(
            now.year, now.month, now.day, openTime.hour, openTime.minute);
        final closeDateTime = DateTime(
            now.year, now.month, now.day, closeTime.hour, closeTime.minute);

        if (now.isAfter(openDateTime) && now.isBefore(closeDateTime)) {
          return 'Open - closes at ${timeFormatter.format(closeDateTime)}';
        } else {
          return 'Closed - opens at ${timeFormatter.format(openDateTime)}';
        }
      } else if (openTime != null) {
        return 'Closed - opens at ${timeFormatter.format(openTime)}';
      }
    }
  }

  return 'Closed - no hours available';
}

List<DocumentReference> convertHivesIDsToReferences(
  List<String> ids,
  String collectionPath,
) {
  final references = <DocumentReference>[];

  for (final id in ids) {
    references
        .add(FirebaseFirestore.instance.collection(collectionPath).doc(id));
  }

  return references;
}

String? replaceLastMention(
  String text,
  String selectedUser,
) {
  RegExp mentionRegex = RegExp(r'@\w*');
  List<RegExpMatch> matches = mentionRegex.allMatches(text).toList();

  // If no mentions exist, return text as is
  if (matches.isEmpty) return text;

  // Track mention being edited
  RegExpMatch? mentionToReplace;
  int mentionIndex = -1; // Store index to identify which mention is edited

  for (int i = 0; i < matches.length; i++) {
    String mentionText = text.substring(matches[i].start, matches[i].end);

    // Identify the mention being edited (incomplete or modified mention)
    if (mentionText.endsWith('@') ||
        mentionText.length < selectedUser.length + 2) {
      mentionToReplace = matches[i];
      mentionIndex = i;
      break;
    }
  }

  // If no incomplete mention is found, determine the closest match
  if (mentionToReplace == null) {
    for (int i = matches.length - 1; i >= 0; i--) {
      String mentionText = text.substring(matches[i].start, matches[i].end);
      if (mentionText.contains('@')) {
        mentionToReplace = matches[i];
        mentionIndex = i;
        break;
      }
    }
  }

  // Ensure a valid mention was found
  if (mentionToReplace == null) return text;

  // Extract text before and after the mention
  String beforeMention = text.substring(0, mentionToReplace.start);
  String afterMention = text.substring(mentionToReplace.end);

  // Replace the mention with the selected user
  String updatedText = '$beforeMention@$selectedUser $afterMention';

  return updatedText;
}

int countChars(String? text) {
  // Counts characters, ignoring leading/trailing whitespace.
  // Safe for null input.
  final string = (text ?? '').trim();

  // count the number of chars in a given string
  return string.length; // Return the length of the string
}

bool isSumGreaterThan10(
  List<String> uploadedMedia,
  List<String> imagePaths,
) {
  // take two lists and return the sum of their objects
  int sum = uploadedMedia.length +
      imagePaths.length; // Calculate the sum of the lengths of both lists
  if (sum > 10) return true;
  return false;
}

List<String> computeMutualConnections(
  String myUid,
  List<String> myConnectionsList,
  List<String> connectionsList,
) {
  // Create a set to avoid duplicates.
  final Set<String> combined = Set<String>.from(connectionsList);
  ;

  // Remove UIDs that are already my direct friends.
  combined.removeAll(myConnectionsList);

  // Remove your own UID.
  combined.remove(myUid);

  // Return the result as a list.
  return combined.toList();
}

String? imageToString(String? imagePath) {
  print('Image Path: $imagePath');
  if (imagePath is String) {
    return imagePath;
  }
  return imagePath?.toString() ?? '';
}

List<String> uploadedFileToImagePath(List<FFUploadedFile> files) {
  return files.map((file) {
    if (file.name != null && file.name!.isNotEmpty && file.bytes != null) {
      // Simulate a path using name – useful for preview purposes
      return '/tmp/${file.name}';
    } else {
      return '';
    }
  }).toList();
}

List<String> filterUsersBySearch(
  List<String> authUserNames,
  String searchText,
  List<String> chatRef,
  List<String> otherUserNames,
) {
  final lowerSearch = searchText.toLowerCase();
  final filteredRefs = <String>[];

  for (int i = 0; i < authUserNames.length; i++) {
    final authName = authUserNames[i].toLowerCase();
    final otherName = otherUserNames[i].toLowerCase();

    if (authName.contains(lowerSearch) || otherName.contains(lowerSearch)) {
      filteredRefs.add(chatRef[i]);
    }
  }

  return filteredRefs;
}

DateTime? getTimePlusHourCount(int? hourCount) {
  // take in hourCount and return the next datetime plust that hour count and zero minutes must be exactly on the hour
  if (hourCount == null) return null; // Return null if hourCount is null
  DateTime now = DateTime.now(); // Get current date and time
  DateTime nextHour =
      now.add(Duration(hours: hourCount)); // Add hourCount to current time
  return DateTime(nextHour.year, nextHour.month, nextHour.day,
      nextHour.hour); // Return the next hour with zero minutes
}

List<String> filterHiveChatsBySearch(
  List<String> chatNames,
  String searchText,
  List<String> hiveChatRefs,
) {
  final lowerSearch = searchText.toLowerCase();
  final filteredRefs = <String>[];

  for (int i = 0; i < chatNames.length; i++) {
    final name = chatNames[i].toLowerCase();
    if (name.contains(lowerSearch)) {
      filteredRefs.add(hiveChatRefs[i]);
    }
  }

  return filteredRefs;
}

bool isEndTimeLaterThanStartTime(
  DateTime startTime,
  DateTime endTime,
) {
  // check if second time is later than first time
  return endTime.isAfter(startTime);
}

List<int> getDurationFromDateTime(
  DateTime startTime,
  DateTime endTime,
) {
  // takes two datetimes and returns the duration between them in hours and minutes
  Duration duration = endTime.difference(startTime);
  int hours = duration.inHours;
  int minutes = duration.inMinutes.remainder(60);
  return [hours, minutes];
}

String timeAgoFormat(DateTime inputTime) {
  final now = DateTime.now();
  final diff = now.difference(inputTime);

  if (diff.inSeconds < 60) {
    return '${diff.inSeconds} sec ago';
  } else if (diff.inMinutes < 60) {
    return '${diff.inMinutes} min ago';
  } else if (diff.inHours < 24) {
    return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
  } else if (diff.inDays < 7) {
    return '${diff.inDays} day${diff.inDays == 1 ? '' : 's'} ago';
  } else {
    final weeks = (diff.inDays / 7).floor();
    return '${weeks} week${weeks == 1 ? '' : 's'} ago';
  }
}

List<DocumentReference> getMutualConnectionsDocumentReferences(
  List<DocumentReference> listA,
  List<DocumentReference> listB,
  DocumentReference viewedUserRef,
) {
  final setA = Set<DocumentReference>.from(listA);
  final setB = Set<DocumentReference>.from(listB);

  final mutual = setA.intersection(setB);

  // Exclude the viewed user if they somehow exist in the list
  final filtered = mutual.where((ref) => ref != viewedUserRef).toList();

  return filtered;
}

List<String> filterHivesBySearch(
  List<String> hiveNames,
  String searchText,
  List<String> hiveDocIds,
) {
  final lowerSearch = searchText.toLowerCase();
  final filtered = <String>[];

  for (int i = 0; i < hiveNames.length; i++) {
    final name = hiveNames[i].toLowerCase();
    if (name.contains(lowerSearch)) {
      filtered.add(hiveDocIds[i]);
    }
  }

  return filtered;
}

bool? containsAtSymbol(
  String? commentString,
  bool userSelected,
) {
  // checks if input string contains the "@" symbol
  if (userSelected) {
    return false; // Hide the user list when a user is selected
  }
  return commentString?.contains('@') ?? false; // Ensure it never returns null
}

DateTime? beginningToday() {
  // return the time of the beginning of the current day
  DateTime now = DateTime.now();
  DateTime beginningOfDay = DateTime(now.year, now.month, now.day);
  return beginningOfDay;
}

bool? containsSpace(String username) {
  return username.contains(' ');
}

bool isValidDateRange(
  DateTime startDate,
  DateTime endDate,
) {
  final difference = endDate.difference(startDate).inDays;
  return difference >= 0 && difference <= 14;
}

DateTime combineDateAndTime(
  DateTime selectedDate,
  DateTime selectedTime,
) {
  return DateTime(
    selectedDate.year,
    selectedDate.month,
    selectedDate.day,
    selectedTime.hour,
    selectedTime.minute,
  );
}

DateTime getDateTime14DaysLater(DateTime startDate) {
  // take start datetime and return datetime fourteen days later
  return startDate.add(Duration(days: 14));
}

List<AllChatsStruct> filterAllChatsList(
  List<AllChatsStruct> allChatsList,
  String searchText,
) {
  final lowerSearch = searchText.toLowerCase();

  return allChatsList.where((item) {
    final authName = item.authUserName?.toLowerCase() ?? '';
    final othName = item.othUserName?.toLowerCase() ?? '';
    final hiveName = item.hiveName?.toLowerCase() ?? '';

    return authName.contains(lowerSearch) ||
        othName.contains(lowerSearch) ||
        hiveName.contains(lowerSearch);
  }).toList();
}

bool? tTL10Min(DateTime cachedTime) {
  // takes current time and subtracts input cachedTime. returns true if time is greater than 10 minutes other wise return false
  final currentTime = DateTime.now();
  final difference = currentTime.difference(cachedTime);
  print("TTL ${difference.inMinutes > 10}");
  return difference.inMinutes > 10;
}

String dateLabelFormat(DateTime inputDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final eventDay = DateTime(inputDate.year, inputDate.month, inputDate.day);

  final diffDays = eventDay.difference(today).inDays;

  // TODAY
  if (diffDays == 0) {
    return "Tonight";
  }
  // TOMORROW
  else if (diffDays == 1) {
    return "Tomorrow";
  }
  // WITHIN NEXT 7 DAYS
  else if (diffDays > 1 && diffDays <= 7) {
    return _weekdayName(eventDay.weekday);
  }
  // YESTERDAY
  else if (diffDays == -1) {
    return "Yesterday";
  }
  // PAST DATE (before yesterday)
  else if (diffDays < -1) {
    return "${_monthName(eventDay.month)} ${eventDay.day}";
  }
  // FUTURE DATE (more than 7 days ahead)
  else {
    return "${_monthName(eventDay.month)} ${eventDay.day}";
  }
}

String _weekdayName(int weekday) {
  const weekdays = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday"
  ];
  return weekdays[weekday - 1];
}

String _monthName(int month) {
  const months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];
  return months[month - 1];
}

int convertDoubleToInt(double sliderValue) {
  if (sliderValue.isNaN || !sliderValue.isFinite) return 0;
  return sliderValue
      .round(); // or: value.floor() / value.ceil() / value.toInt()
}
