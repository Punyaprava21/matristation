// lib/models/policy_section_model.dart
class PolicySectionModel {
  final String title;
  final String content;

  PolicySectionModel({
    required this.title,
    required this.content,
  });

  // Factory method to create from JSON if API is involved
  factory PolicySectionModel.fromJson(Map<String, dynamic> json) {
    return PolicySectionModel(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}