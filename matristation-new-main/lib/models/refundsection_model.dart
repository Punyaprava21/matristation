// lib/models/refund_section_model.dart
class RefundSectionModel {
  final String title;
  final String content;

  RefundSectionModel({
    required this.title,
    required this.content,
  });

  // Factory method to create from JSON if API is involved
  factory RefundSectionModel.fromJson(Map<String, dynamic> json) {
    return RefundSectionModel(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}