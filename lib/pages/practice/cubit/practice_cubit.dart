import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/network/dio/api_exception.dart';
import 'package:voca_voca/core/repository/practice/practice_repo.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/core/utils/custom_toast.dart';

part 'practice_state.dart';

class PracticeCubit extends Cubit<PracticeState> {
  PracticeCubit() : super(PracticeState.initial());

  ScrollController practiceContainerScrollController = ScrollController();
  void scrollToBottom() {
    if (practiceContainerScrollController.hasClients) {
      practiceContainerScrollController.animateTo(
        practiceContainerScrollController.position.maxScrollExtent +
            150.heightMultiplier,
        duration: Duration(milliseconds: 100),
        curve: Curves.easeOut,
      );
    }
  }

  bool initialized = false;
  void init() async {
    if (initialized) return;
    initialized = true;
    _currentPage = 1;
    emit(state.copyWith(currentPage: 0, totalPages: 1));
    await fetchSavedTranslations(page: 1, isFirstTime: true);
  }

  void fetchSavedWordForPractice({required String id}) async {
    emit(state.copyWith(savedWrodApiStatus: ApiStatus.loading));
    initialized = false;
    try {
      final practiceWord = await PracticeRepo.fetchPracticeWord(id: id);
      final decodedWord = NewTranslationData.fromJson(practiceWord.data);
      emit(
        state.copyWith(
          currentWordCnt: 0,
          savedTranslations: [decodedWord],
          showExapmpleSentences: false,
        ),
      );
      emit(state.copyWith(savedWrodApiStatus: ApiStatus.success));
    } on ApiException catch (e) {
      customToast(message: e.message);
      emit(state.copyWith(savedWrodApiStatus: ApiStatus.failed));
    }
  }

  void onNextWordTap() async {
    final current = state.currentWordCnt;
    final total = state.totalMarkAsKnownData;

    if (state.savedTranslations?.isEmpty ?? true) {
      customToast(message: "No saved words to practice");
      return;
    }

    if (current < (state.savedTranslations?.length ?? 0) - 1) {
      final newWordCnt = current + 1;
      double progressPercent = (newWordCnt + 1) / total;

      emit(
        state.copyWith(
          currentWordCnt: newWordCnt,
          wordProgressPercent: progressPercent.clamp(0.0, 1.0),
          showExapmpleSentences: false,
        ),
      );

      // Fetch next page after every 10 words
      if ((newWordCnt + 1) % 10 == 0 && state.currentPage < state.totalPages) {
        await fetchSavedTranslations(page: state.currentPage + 1);
      }
    }
  }

  void toggleExampleSentences() {
    emit(state.copyWith(showExapmpleSentences: !state.showExapmpleSentences));
    scrollToBottom();
  }

  void onBackTap() {
    if (state.currentWordCnt >= 1) {
      final totalWords = state.savedTranslations!.length;
      final newWordCnt = state.currentWordCnt - 1;
      final progressPercent = (((newWordCnt + 1) / totalWords) * 100) / 100;

      emit(
        state.copyWith(
          currentWordCnt: newWordCnt,
          wordProgressPercent: progressPercent,
          showExapmpleSentences: false,
        ),
      );
    }
  }

  int _currentPage = 1;

  Future<void> fetchSavedTranslations({
    int page = 1,
    bool isFirstTime = false,
  }) async {
    emit(state.copyWith(savedWrodApiStatus: ApiStatus.loading));
    try {
      final response = await PracticeRepo.fetchSavedTranslationsPaginated(
        page: page,
      );
      if (isFirstTime == true) {
        emit(state.copyWith(savedTranslations: []));
      }
      final List<NewTranslationData> newList =
          response.data?.where((e) => e.markAsKnown == false).toList() ?? [];

      final combinedList = [...?state.savedTranslations, ...newList];
      final totalWords = response.totalMarkAsKnownData ?? 0;

      double initialPercent = 0;
      if (totalWords > 0) {
        initialPercent = ((state.currentWordCnt + 1) / totalWords).clamp(
          0.0,
          1.0,
        );
      }

      _currentPage = page;

      emit(
        state.copyWith(
          savedTranslations: combinedList,
          savedWrodApiStatus: ApiStatus.success,
          wordProgressPercent: initialPercent,
          currentPage: response.currentPage ?? page,
          totalPages: response.totalPages ?? 1,
          totalMarkAsKnownData: response.totalMarkAsKnownData ?? 0,
        ),
      );
    } on ApiException catch (e) {
      customToast(message: e.message);
      emit(state.copyWith(savedWrodApiStatus: ApiStatus.failed));
    }
  }

  Future<void> refreshPracticeWords() async {
    _currentPage = 1;
    emit(
      state.copyWith(
        savedTranslations: [],
        currentWordCnt: 0,
        wordProgressPercent: 0,
        currentPage: 1,
        totalPages: 1,
        totalMarkAsKnownData: 0,
        savedWrodApiStatus: ApiStatus.loading,
      ),
    );
    await fetchSavedTranslations(page: _currentPage);
  }

  Future<void> markAsKnown({
    required String id,
    bool isPractice = false,
  }) async {
    try {
      final updatedList = List<NewTranslationData>.from(
        state.savedTranslations ?? [],
      );
      updatedList.removeWhere((item) => item.id == id);

      double updatedPercent = 0;
      if (updatedList.isNotEmpty) {
        final clampedIndex = state.currentWordCnt.clamp(
          0,
          updatedList.length - 1,
        );
        updatedPercent =
            (((clampedIndex + 1) / updatedList.length) * 100) / 100;
      }

      emit(
        state.copyWith(
          savedTranslations: updatedList,
          currentWordCnt: 0,
          wordProgressPercent: updatedPercent,
          totalMarkAsKnownData: updatedList.length,
        ),
      );
      if (isPractice) {
        if (kIsWeb) {
          Pages.appRouter.pop();
        }
      }
      final response = await PracticeRepo.markAsKnown(id: id);
      if (response['success']) {
        customToast(message: response['msg'], isSuccess: true);
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    }
  }
}
