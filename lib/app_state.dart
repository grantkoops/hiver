import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _hasContactsPermssions =
          prefs.getBool('ff_hasContactsPermssions') ?? _hasContactsPermssions;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _searchIsActive = false;
  bool get searchIsActive => _searchIsActive;
  set searchIsActive(bool value) {
    _searchIsActive = value;
  }

  String _currentPage = 'home';
  String get currentPage => _currentPage;
  set currentPage(String value) {
    _currentPage = value;
  }

  String _previousPage = 'home';
  String get previousPage => _previousPage;
  set previousPage(String value) {
    _previousPage = value;
  }

  bool _allowedToNavigateBack = true;
  bool get allowedToNavigateBack => _allowedToNavigateBack;
  set allowedToNavigateBack(bool value) {
    _allowedToNavigateBack = value;
  }

  String _navBarBoldTracker = 'home';
  String get navBarBoldTracker => _navBarBoldTracker;
  set navBarBoldTracker(String value) {
    _navBarBoldTracker = value;
  }

  String _filteredHiveType = 'All';
  String get filteredHiveType => _filteredHiveType;
  set filteredHiveType(String value) {
    _filteredHiveType = value;
  }

  String _filteredHiveSize = '';
  String get filteredHiveSize => _filteredHiveSize;
  set filteredHiveSize(String value) {
    _filteredHiveSize = value;
  }

  DateTime? _filteredDate;
  DateTime? get filteredDate => _filteredDate;
  set filteredDate(DateTime? value) {
    _filteredDate = value;
  }

  bool _filteredDateBefore = false;
  bool get filteredDateBefore => _filteredDateBefore;
  set filteredDateBefore(bool value) {
    _filteredDateBefore = value;
  }

  bool _disableCheckbox = false;
  bool get disableCheckbox => _disableCheckbox;
  set disableCheckbox(bool value) {
    _disableCheckbox = value;
  }

  LatLng? _defaultLocation = LatLng(0, 0);
  LatLng? get defaultLocation => _defaultLocation;
  set defaultLocation(LatLng? value) {
    _defaultLocation = value;
  }

  LatLng? _testLocation = LatLng(41.357254, -88.4211785);
  LatLng? get testLocation => _testLocation;
  set testLocation(LatLng? value) {
    _testLocation = value;
  }

  double _searchRadiusMiles = 100.0;
  double get searchRadiusMiles => _searchRadiusMiles;
  set searchRadiusMiles(double value) {
    _searchRadiusMiles = value;
  }

  double _additionalSearchRadiusKm = 30.0;
  double get additionalSearchRadiusKm => _additionalSearchRadiusKm;
  set additionalSearchRadiusKm(double value) {
    _additionalSearchRadiusKm = value;
  }

  bool _hasContactsPermssions = false;
  bool get hasContactsPermssions => _hasContactsPermssions;
  set hasContactsPermssions(bool value) {
    _hasContactsPermssions = value;
    prefs.setBool('ff_hasContactsPermssions', value);
  }

  /// Used for business create account process
  LatLng? _USCoordinates = LatLng(39.11553139999999, -94.62678729999999);
  LatLng? get USCoordinates => _USCoordinates;
  set USCoordinates(LatLng? value) {
    _USCoordinates = value;
  }

  BusinessInfoStruct _businessCreateAccountInfo = BusinessInfoStruct();
  BusinessInfoStruct get businessCreateAccountInfo =>
      _businessCreateAccountInfo;
  set businessCreateAccountInfo(BusinessInfoStruct value) {
    _businessCreateAccountInfo = value;
  }

  void updateBusinessCreateAccountInfoStruct(
      Function(BusinessInfoStruct) updateFn) {
    updateFn(_businessCreateAccountInfo);
  }

  DocumentReference? _developmentUsernamesDocumentRef =
      FirebaseFirestore.instance.doc('/usernames/1raPFLkMh8CKgKev4byw');
  DocumentReference? get developmentUsernamesDocumentRef =>
      _developmentUsernamesDocumentRef;
  set developmentUsernamesDocumentRef(DocumentReference? value) {
    _developmentUsernamesDocumentRef = value;
  }

  DocumentReference? _productionUsernamesDocumentRef =
      FirebaseFirestore.instance.doc('/usernames/ipUCrb5vAd7L0QMiF5oB');
  DocumentReference? get productionUsernamesDocumentRef =>
      _productionUsernamesDocumentRef;
  set productionUsernamesDocumentRef(DocumentReference? value) {
    _productionUsernamesDocumentRef = value;
  }

  bool _shouldRefreshChats = false;
  bool get shouldRefreshChats => _shouldRefreshChats;
  set shouldRefreshChats(bool value) {
    _shouldRefreshChats = value;
  }

  DateTime? _cachedTime;
  DateTime? get cachedTime => _cachedTime;
  set cachedTime(DateTime? value) {
    _cachedTime = value;
  }

  LatLng? _localCoordinates = LatLng(41.3573, 88.4212);
  LatLng? get localCoordinates => _localCoordinates;
  set localCoordinates(LatLng? value) {
    _localCoordinates = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
