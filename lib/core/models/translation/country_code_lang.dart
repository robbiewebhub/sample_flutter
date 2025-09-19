class CountryCodeLang {
  final String country;
  final String? code;
  final String countryImage;

  CountryCodeLang({
    required this.country,
    this.code,
    required this.countryImage,
  });

  factory CountryCodeLang.fromJson(Map<String, dynamic> json) {
    final code = json['code'] as String?;
    final path = json['path'] as String?;

    final fallbackFlagCode = code != null ? getFlagCode(code) : 'us';

    // Only use the path if it's a valid URL
    final isValidUrl =
        path != null && (path.startsWith('http') || path.startsWith('https'));

    final imageUrl =
        isValidUrl
            ? path
            : 'https://flagcdn.com/w320/${fallbackFlagCode.toLowerCase()}.png';

    return CountryCodeLang(
      country: json['name'] ?? '',
      code: code,
      countryImage: imageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': country, 'code': code, 'path': countryImage};
  }

  /// Internal static method for mapping language code to country code for flags
  static String getFlagCode(String langCode) {
    final map = {
      'ar': 'sa',
      'bg': 'bg',
      'cs': 'cz',
      'da': 'dk',
      'de': 'de',
      'el': 'gr',
      'en': 'us',
      'es': 'es',
      'et': 'ee',
      'fi': 'fi',
      'fr': 'fr',
      'he': 'il',
      'hu': 'hu',
      'id': 'id',
      'it': 'it',
      'ja': 'jp',
      'ko': 'kr',
      'lt': 'lt',
      'lv': 'lv',
      'nb': 'no',
      'nl': 'nl',
      'pl': 'pl',
      'pt': 'pt',
      'rm': 'ch',
      'ru': 'ru',
      'sk': 'sk',
      'sl': 'si',
      'sv': 'se',
      'th': 'th',
      'tr': 'tr',
      'uk': 'ua',
      'vi': 'vn',
      'zh': 'cn',
    };

    return map[langCode.toLowerCase()] ?? 'us'; // fallback to US
  }
}
