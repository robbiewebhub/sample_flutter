part of 'save_word_cubit.dart';

class SaveWordState extends Equatable {
  final List<NewTranslationData> savedTranslations;
  final bool isLoading;
  final String searchQuery;
  final bool isSearching;
  final int currentPage;
  final int totalPages;
  final bool isFetchingMore;

  const SaveWordState({
    required this.savedTranslations,
    required this.isLoading,
    required this.searchQuery,
    required this.isSearching,
    required this.currentPage,
    required this.totalPages,
    required this.isFetchingMore,
  });

  const SaveWordState.init()
    : savedTranslations = const [],
      isLoading = false,
      searchQuery = '',
      isSearching = false,
      currentPage = 0,
      totalPages = 1,
      isFetchingMore = false;

  SaveWordState copyWith({
    List<NewTranslationData>? savedTranslations,
    bool? isLoading,
    String? searchQuery,
    bool? isSearching,
    int? currentPage,
    int? totalPages,
    bool? isFetchingMore,
  }) {
    return SaveWordState(
      savedTranslations: savedTranslations ?? this.savedTranslations,
      isLoading: isLoading ?? this.isLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
    );
  }

  @override
  List<Object> get props => [
    savedTranslations,
    isLoading,
    searchQuery,
    isSearching,
    currentPage,
    totalPages,
    isFetchingMore,
  ];
}
