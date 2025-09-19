class SavedTranslationModel {
  final String originalText;
  final String translatedText;
  final String sourceLang;
  final String targetLang;
  final List<String> examples;

  SavedTranslationModel({
    required this.originalText,
    required this.translatedText,
    required this.sourceLang,
    required this.targetLang,
    required this.examples,
  });

  factory SavedTranslationModel.fromJson(Map<String, dynamic> json) {
    return SavedTranslationModel(
      originalText: json['originalText'] ?? '',
      translatedText: json['translatedText'] ?? '',
      sourceLang: json['sourceLang'] ?? '',
      targetLang: json['targetLang'] ?? '',
      examples: List<String>.from(json['examples'] ?? []),
    );
  }
}
