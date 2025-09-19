class StatisticsModel {
  final bool? success;
  final String? msg;
  final StatisticsData? data;

  const StatisticsModel({this.success, this.msg, this.data});

  StatisticsModel copyWith({
    bool? success,
    String? msg,
    StatisticsData? data,
  }) => StatisticsModel(
    success: success ?? this.success,
    msg: msg ?? this.msg,
    data: data ?? this.data,
  );

  factory StatisticsModel.fromJson(Map<String, dynamic> json) =>
      StatisticsModel(
        success: json["success"],
        msg: json["msg"],
        data:
            json["data"] == null ? null : StatisticsData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "msg": msg,
    "data": data?.toJson(),
  };
}

class StatisticsData {
  WeeklyStats? weekly;
  OverallStats? overall;

  StatisticsData({this.weekly, this.overall});

  StatisticsData copyWith({WeeklyStats? weekly, OverallStats? overall}) =>
      StatisticsData(
        weekly: weekly ?? this.weekly,
        overall: overall ?? this.overall,
      );

  factory StatisticsData.fromJson(Map<String, dynamic> json) => StatisticsData(
    weekly:
        json["weekly"] == null ? null : WeeklyStats.fromJson(json["weekly"]),
    overall:
        json["overall"] == null ? null : OverallStats.fromJson(json["overall"]),
  );

  Map<String, dynamic> toJson() => {
    "weekly": weekly?.toJson(),
    "overall": overall?.toJson(),
  };
}

class WeeklyStats {
  int? known;
  int? goal;

  WeeklyStats({this.known, this.goal});

  WeeklyStats copyWith({int? known, int? goal}) =>
      WeeklyStats(known: known ?? this.known, goal: goal ?? this.goal);

  factory WeeklyStats.fromJson(Map<String, dynamic> json) =>
      WeeklyStats(known: json["known"], goal: json["goal"]);

  Map<String, dynamic> toJson() => {"known": known, "goal": goal};
}

class OverallStats {
  int? known;
  int? total;
  String? percentage;

  OverallStats({this.known, this.total, this.percentage});

  OverallStats copyWith({int? known, int? total, String? percentage}) =>
      OverallStats(
        known: known ?? this.known,
        total: total ?? this.total,
        percentage: percentage ?? this.percentage,
      );

  factory OverallStats.fromJson(Map<String, dynamic> json) => OverallStats(
    known: json["known"],
    total: json["total"],
    percentage: json["percentage"].toString(),
  );

  Map<String, dynamic> toJson() => {
    "known": known,
    "total": total,
    "percentage": percentage,
  };
}
