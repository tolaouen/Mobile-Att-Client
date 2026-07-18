import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat _date = DateFormat('dd, MMM yyyy');
  static final DateFormat _shortDate = DateFormat('dd/MM/yyyy');
  static final DateFormat _fullDate = DateFormat('EEEE, MMM d, yyyy');
  static final DateFormat _day = DateFormat('EEEE');
  static final DateFormat _month = DateFormat('MMM');
  static final DateFormat _time = DateFormat('hh:mm a');
  static final DateFormat _created = DateFormat('MMM d, yyyy');

  static String date(DateTime value) => _date.format(value);
  static String shortDate(DateTime value) => _shortDate.format(value);
  static String fullDate(DateTime value) => _fullDate.format(value);
  static String day(DateTime value) => _day.format(value);
  static String month(DateTime value) => _month.format(value);
  static String time(DateTime? value) =>
      value == null ? '--:--' : _time.format(value);
  static String created(DateTime value) => _created.format(value);
}
