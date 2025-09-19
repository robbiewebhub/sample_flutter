import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voca_voca/components/common_widgets/app_debouncer.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';
import 'package:voca_voca/core/network/dio/api_exception.dart';
import 'package:voca_voca/core/repository/translation/translation_repository.dart';
import 'package:voca_voca/core/utils/custom_toast.dart';

part 'save_word_state.dart';

class SaveWordCubit extends Cubit<SaveWordState> {
  SaveWordCubit({required this.repository}) : super(SaveWordState.init()) {
    _deBouncer = AppDeBouncer(delay: const Duration(milliseconds: 600));
  }

  final TranslationRepository repository;
  bool initialized = false;

  void init() async {
    if (initialized) return;
    initialized = true;
    await loadMoreTranslations();
  }

  late AppDeBouncer _deBouncer;

  Future<void> loadMoreTranslations() async {
    if (state.isFetchingMore ||
        state.currentPage >= state.totalPages ||
        state.isSearching) {
      return;
    }

    final isFirstLoad = state.currentPage == 0;

    emit(state.copyWith(isFetchingMore: true, isLoading: isFirstLoad));

    try {
      final nextPage = state.currentPage + 1;
      final response = await repository.fetchSavedTranslationsPaginated(
        page: nextPage,
      );

      final existingIds = state.savedTranslations.map((e) => e.id).toSet();
      final newItems =
          (response.data ?? [])
              .where((item) => !existingIds.contains(item.id))
              .toList();

      emit(
        state.copyWith(
          savedTranslations: [...state.savedTranslations, ...newItems],
          currentPage: response.currentPage ?? nextPage,
          totalPages: response.totalPages ?? state.totalPages,
        ),
      );
    } finally {
      emit(state.copyWith(isFetchingMore: false, isLoading: false));
    }
  }

  Future<void> clearSearch() async {
    emit(state.copyWith(searchQuery: '', isSearching: false));
    loadMoreTranslations();
  }

  Future<void> refreshTranslations() async {
    emit(
      state.copyWith(
        isLoading: true,
        currentPage: 0,
        totalPages: 1,
        savedTranslations: [],
      ),
    );

    try {
      final response = await repository.fetchSavedTranslationsPaginated(
        page: 1,
      );
      emit(
        state.copyWith(
          savedTranslations: response.data ?? [],
          currentPage: response.currentPage ?? 1,
          totalPages: response.totalPages ?? 1,
        ),
      );
    } catch (e) {
      customToast(message: 'Failed to refresh translations');
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> deleteTranslation(String id) async {
    try {
      final response = await repository.deleteTranslation(id);

      if (response.success == true) {
        final updatedList = List<NewTranslationData>.from(
          state.savedTranslations,
        )..removeWhere((item) => item.id == id);

        emit(state.copyWith(savedTranslations: updatedList));
        customToast(isSuccess: true, message: 'Deleted successfully');
      } else {
        customToast(message: 'Failed to delete');
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    } catch (e) {
      customToast(message: "Unexpected error occurred");
    }
  }

  void onSearchQueryChanged(String query) {
    final trimmedQuery = query.trim();

    emit(
      state.copyWith(
        searchQuery: trimmedQuery,
        currentPage: 0,
        totalPages: 1,
        savedTranslations: [],
        isSearching: trimmedQuery.isNotEmpty,
      ),
    );

    if (trimmedQuery.isEmpty) {
      loadMoreTranslations();
    } else {
      searchSavedTranslations(trimmedQuery);
    }
  }

  void search(String query) {
    _deBouncer.call(() {
      onSearchQueryChanged(query);
    });
  }

  Future<void> searchSavedTranslations(String query) async {
    emit(state.copyWith(isLoading: true, isSearching: true));

    try {
      final response = await repository.searchSavedTranslations(query);

      if (response.success == true) {
        emit(state.copyWith(savedTranslations: response.data ?? []));
      } else {
        customToast(message: response.msg ?? 'Search failed');
      }
    } on ApiException catch (e) {
      customToast(message: e.message);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }

  void callInit() {
    emit(SaveWordState.init());
  }
}
