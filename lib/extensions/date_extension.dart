import '../core/utils/date_formatter.dart';

extension DateExtension on DateTime {
  String get formattedDate => DateFormatter.date(this);
  String get formattedShortDate => DateFormatter.shortDate(this);
  String get formattedFullDate => DateFormatter.fullDate(this);
}
