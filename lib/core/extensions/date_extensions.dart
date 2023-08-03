extension DateTimeExtension on DateTime {
  String get formatted => '\$month/\$day/\$year';
  String get timeAgo {
    final diff = DateTime.now().difference(this);
    if (diff.inDays > 365) return '\${diff.inDays ~/ 365}y ago';
    if (diff.inDays > 30) return '\${diff.inDays ~/ 30}mo ago';
    if (diff.inDays > 0) return '\${diff.inDays}d ago';
    if (diff.inHours > 0) return '\${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '\${diff.inMinutes}m ago';
    return 'just now';
  }
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  bool get isOverdue => isBefore(DateTime.now()) && !isToday;
}
