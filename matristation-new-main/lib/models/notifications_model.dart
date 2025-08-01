// lib/models/notification_model.dart
class NotificationModel {
  final String title;
  final String message;
  final String time;
  final String iconType;

  NotificationModel({
    required this.title,
    required this.message,
    required this.time,
    required this.iconType,
  });

  // Optional: Factory method to create from JSON if API is involved
  factory NotificationModel.fromJson(Map<String, String> json) {
    return NotificationModel(
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      time: json['time'] ?? '',
      iconType: json['icon'] ?? 'info',
    );
  }
}
