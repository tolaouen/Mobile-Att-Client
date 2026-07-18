class DurationHelper {
  static String fromMinutes(int? minutes) {
    if (minutes == null) {
      return '--';
    }
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return '${hours}h ${mins}m';
  }
}
