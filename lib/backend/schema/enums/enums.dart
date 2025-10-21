import 'package:ff_commons/flutter_flow/enums.dart';
export 'package:ff_commons/flutter_flow/enums.dart';

enum Languages {
  English,
  Spanish,
}

enum HiveTypes {
  All,
  Social,
  Food,
  Active,
  Community,
  Career,
}

enum Atmosphere {
  Friendly,
  Loud,
  Comfortable,
  Quiet,
  Energetic,
  Relaxed,
  Romantic,
  Peaceful,
  Casual,
  Artsy,
  Social,
  Active,
}

enum Months {
  Jan,
  Feb,
  Mar,
  Apr,
  May,
  Jun,
  Jul,
  Aug,
  Sep,
  Oct,
  Nov,
  Dec,
}

enum Interests {
  Music,
  Food,
  Sports,
  Politics,
  Animals,
  Comedy,
  Travel,
  Beauty,
  Style,
  Art,
  Gaming,
  Science,
  Education,
  Dance,
  DIY,
  Auto,
  Lifehacks,
  Outdoors,
  Family,
  Reading,
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Languages):
      return Languages.values.deserialize(value) as T?;
    case (HiveTypes):
      return HiveTypes.values.deserialize(value) as T?;
    case (Atmosphere):
      return Atmosphere.values.deserialize(value) as T?;
    case (Months):
      return Months.values.deserialize(value) as T?;
    case (Interests):
      return Interests.values.deserialize(value) as T?;
    default:
      return null;
  }
}
