import 'package:flutter/widgets.dart';

class FFIcons {
  FFIcons._();

  static const String _myFlutterAppFamily = 'MyFlutterApp';
  static const String _searchIconFamily = 'SearchIcon';
  static const String _newSearchFamily = 'NewSearch';
  static const String _filterIconFamily = 'FilterIcon';

  // MyFlutterApp
  static const IconData kglobe =
      IconData(0xe800, fontFamily: _myFlutterAppFamily);

  // search_icon
  static const IconData ksearchglass =
      IconData(0xe000, fontFamily: _searchIconFamily);

  // new_search
  static const IconData kfeedpage =
      IconData(0xe000, fontFamily: _newSearchFamily);

  // filter_icon
  static const IconData kfilter =
      IconData(0xe000, fontFamily: _filterIconFamily);
}
