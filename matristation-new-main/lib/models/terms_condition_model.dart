// lib/models/terms_section_model.dart
class TermsSectionModel {
  final String title;
  final String content;

  TermsSectionModel({
    required this.title,
    required this.content,
  });

  // Factory method to create from JSON if API is involved
  factory TermsSectionModel.fromJson(Map<String, dynamic> json) {
    return TermsSectionModel(
      title: json['title'] ?? '',
      content: json['content'] ?? '',
    );
  }
}