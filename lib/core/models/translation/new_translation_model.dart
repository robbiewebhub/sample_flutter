class NewTranslationModel {
  bool? success;
  String? msg;
  List<NewTranslationData>? data;
  int? totalPages;
  int? currentPage;

  NewTranslationModel({
    this.success,
    this.msg,
    this.data,
    this.totalPages,
    this.currentPage,
  });

  NewTranslationModel copyWith({
    bool? success,
    String? msg,
    List<NewTranslationData>? data,
    int? totalPages,
    int? currentPage,
  }) {
    return NewTranslationModel(
      success: success ?? this.success,
      msg: msg ?? this.msg,
      data: data ?? this.data,
      totalPages: totalPages ?? this.totalPages,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  factory NewTranslationModel.fromJson(Map<String, dynamic> json) {
    return NewTranslationModel(
      success: json["success"],
      msg: json["msg"],
      data: json["data"] == null
          ? []
          : List<NewTranslationData>.from(
              json["data"].map((x) => NewTranslationData.fromJson(x))),
      totalPages: json["totalPages"],
      currentPage: json["currentPage"],
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "data":
            data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "totalPages": totalPages,
        "currentPage": currentPage,
      };
}


class NewTranslationData {
  String? id;
  String? user;
  String? originalText;
  String? translatedText;
  String? sourceLang;
  String? targetLang;
  bool? saved;
  bool? markAsKnown;
  List<String>? examples;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  NewTranslationData({
    this.id,
    this.user,
    this.originalText,
    this.translatedText,
    this.sourceLang,
    this.targetLang,
    this.saved,
    this.markAsKnown,
    this.examples,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  NewTranslationData copyWith({
    String? id,
    String? user,
    String? originalText,
    String? translatedText,
    String? sourceLang,
    String? targetLang,
    bool? saved,
    bool? markAsKnown,
    List<String>? examples,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? v,
  }) => NewTranslationData(
    id: id ?? this.id,
    user: user ?? this.user,
    originalText: originalText ?? this.originalText,
    translatedText: translatedText ?? this.translatedText,
    sourceLang: sourceLang ?? this.sourceLang,
    targetLang: targetLang ?? this.targetLang,
    saved: saved ?? this.saved,
    markAsKnown: markAsKnown ?? this.markAsKnown,
    examples: examples ?? this.examples,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    v: v ?? this.v,
  );

  factory NewTranslationData.fromJson(
    Map<String, dynamic> json,
  ) => NewTranslationData(
    id: json["_id"],
    user: json["user"],
    originalText: json["originalText"],
    translatedText: json["translatedText"],
    sourceLang: json["sourceLang"],
    targetLang: json["targetLang"],
    saved: json["saved"],
    markAsKnown: json["markAsKnown"],
    examples:
        json["examples"] == null
            ? []
            : List<String>.from(json["examples"]!.map((x) => x)),
    createdAt:
        json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt:
        json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "user": user,
    "originalText": originalText,
    "translatedText": translatedText,
    "sourceLang": sourceLang,
    "targetLang": targetLang,
    "saved": saved,
    "markAsKnown": markAsKnown,
    "examples":
        examples == null ? [] : List<dynamic>.from(examples!.map((x) => x)),
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "__v": v,
  };
}

class NewPracticeModel {
  bool? success;
  String? msg;
  List<NewTranslationData>? data;
  int? totalPages;
  int? currentPage;
  final int? totalMarkAsKnownData;

  NewPracticeModel({
    this.success,
    this.msg,
    this.data,
    this.totalPages,
    this.currentPage,
    this.totalMarkAsKnownData,
  });

  NewPracticeModel copyWith({
    bool? success,
    String? msg,
    List<NewTranslationData>? data,
    int? totalPages,
    int? currentPage,
    int? totalMarkAsKnownData,
  }) {
    return NewPracticeModel(
      success: success ?? this.success,
      msg: msg ?? this.msg,
      data: data ?? this.data,
      totalPages: totalPages ?? this.totalPages,
      currentPage: currentPage ?? this.currentPage,
      totalMarkAsKnownData : totalMarkAsKnownData ?? this.totalMarkAsKnownData,
    );
  }

  factory NewPracticeModel.fromJson(Map<String, dynamic> json) {
    return NewPracticeModel(
      success: json["success"],
      msg: json["msg"],
      data: json["data"] == null
          ? []
          : List<NewTranslationData>.from(
              json["data"].map((x) => NewTranslationData.fromJson(x))),
      totalPages: json["totalPages"],
      currentPage: json["currentPage"],
      totalMarkAsKnownData :json["totalMarkAsKnownData"],
    );
  }

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "data":
            data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "totalPages": totalPages,
        "currentPage": currentPage,
      };
}