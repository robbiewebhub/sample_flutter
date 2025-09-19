part of 'practice_cubit.dart';

class PracticeState extends Equatable {
  const PracticeState({
    required this.currentWordCnt,
    this.wordProgressPercent,
    this.savedTranslations,
    this.savedWrodApiStatus,
    required this.showExapmpleSentences,
    required this.currentPage,
    required this.totalPages,
    required this.totalMarkAsKnownData,
  });

  final int currentWordCnt;
  final double? wordProgressPercent;
  final List<NewTranslationData>? savedTranslations;
  final ApiStatus? savedWrodApiStatus;
  final bool showExapmpleSentences;
  final int currentPage;
  final int totalPages;
  final int totalMarkAsKnownData;

  const PracticeState.initial()
    : this(
        currentWordCnt: 0,
        wordProgressPercent: 0,
        savedTranslations: const [],
        savedWrodApiStatus: ApiStatus.int,
        showExapmpleSentences: false,
        currentPage : 0,
         totalPages : 1,
         totalMarkAsKnownData :0,
      );

  PracticeState copyWith({
    int? currentWordCnt,
    double? wordProgressPercent,
    List<NewTranslationData>? savedTranslations,
    ApiStatus? savedWrodApiStatus,
    bool? showExapmpleSentences,
    int? currentPage,
     int? totalPages,
     int ?totalMarkAsKnownData,
  }) {
    return PracticeState(
      currentWordCnt: currentWordCnt ?? this.currentWordCnt,
      wordProgressPercent: wordProgressPercent ?? this.wordProgressPercent,
      savedTranslations: savedTranslations ?? this.savedTranslations,
      savedWrodApiStatus: savedWrodApiStatus ?? this.savedWrodApiStatus,
      showExapmpleSentences:
          showExapmpleSentences ?? this.showExapmpleSentences,
          currentPage : currentPage ?? this.currentPage,
            totalPages : totalPages ?? this.totalPages,
              totalMarkAsKnownData : totalMarkAsKnownData ?? this.totalMarkAsKnownData,

    );
  }

  @override
  List<Object?> get props => [
    currentWordCnt,
    wordProgressPercent,
    savedTranslations,
    savedWrodApiStatus,
    showExapmpleSentences,
    currentPage,
    totalPages,
    totalMarkAsKnownData,
  ];
}
