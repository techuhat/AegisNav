class Helpers {
  const Helpers._();

  static String formatTimestamp(DateTime time) {
    return time.toIso8601String();
  }
}
