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

import 'package:geolocator/geolocator.dart';

/// Function to check if a hive location is within a given travel radius in minutes.
Future<bool> locationInRadius(
  int radiusMinutes,
  String transportation,
  LatLng hiveLocation, // Now using FlutterFlow's LatLng
) async {
  try {
    // Get user's current location
    Position currentPosition = await _getCurrentLocation();

    // Convert Position to FlutterFlow LatLng
    LatLng currentLocation = LatLng(
      currentPosition.latitude,
      currentPosition.longitude,
    );

    // Calculate distance between current location and hive location
    double distance = _calculateDistance(currentLocation, hiveLocation);

    // Calculate time to reach hive location based on transportation type
    int timeToReach = _calculateTimeToReach(distance, transportation);

    // Check if the time to reach hive location is within the given radius in minutes
    return timeToReach <= radiusMinutes;
  } catch (e) {
    debugPrint("Error in locationInRadius: $e");
    return false;
  }
}

/// Helper function to get the user's current location
Future<Position> _getCurrentLocation() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Check if location services are enabled
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception("Location services are disabled.");
  }

  // Request location permissions
  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception("Location permission denied.");
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception("Location permissions are permanently denied.");
  }

  // Get current position
  return await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );
}

/// Helper function to calculate distance between two LatLng points using Haversine formula
double _calculateDistance(LatLng start, LatLng end) {
  return Geolocator.distanceBetween(
        start.latitude,
        start.longitude,
        end.latitude,
        end.longitude,
      ) /
      1000; // Convert meters to kilometers
}

/// Helper function to calculate estimated travel time based on distance and transportation mode
int _calculateTimeToReach(double distance, String transportation) {
  double speedKmPerHour;

  switch (transportation.toLowerCase()) {
    case "walking":
      speedKmPerHour = 5; // Average walking speed in km/h
      break;
    case "biking":
      speedKmPerHour = 15; // Average biking speed in km/h
      break;
    case "driving":
      speedKmPerHour = 60; // Average driving speed in km/h
      break;
    default:
      speedKmPerHour = 5; // Default to walking speed
  }

  double timeInHours = distance / speedKmPerHour;
  return (timeInHours * 60).round(); // Convert hours to minutes
}
