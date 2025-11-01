class AlertItem {
  final String id;
  final String title;
  final String subtitle;
  final DateTime time;
  final String? imageUrl;
  final bool isCritical;

  const AlertItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    this.imageUrl,
    this.isCritical = false,
  });
}
