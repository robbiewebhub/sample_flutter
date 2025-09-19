import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voca_voca/components/common/common_functions.dart';

import 'package:voca_voca/components/common_widgets/common_background.dart';
import 'package:voca_voca/components/common_widgets/common_container.dart';
import 'package:voca_voca/components/common_widgets/custom_textfield.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/models/translation/country_code_lang.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/image_loader.dart';
import 'package:voca_voca/pages/profile/cubit/profile_cubit.dart';
import 'package:voca_voca/pages/saved_word/cubit/save_word_cubit.dart';
import 'package:voca_voca/pages/saved_word/widgets/saved_word_tiles.dart';

class SavedWordsPage extends StatefulWidget {
  const SavedWordsPage({super.key});

  @override
  State<SavedWordsPage> createState() => _SavedWordsPageState();
}

class _SavedWordsPageState extends State<SavedWordsPage> {
  late SaveWordCubit savewordcubit;
  late ProfileCubit profileCubit;
  final TextEditingController _searchController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    savewordcubit = context.read<SaveWordCubit>();
    profileCubit = context.read<ProfileCubit>();
    savewordcubit.clearSearch();
    savewordcubit.init();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        savewordcubit.loadMoreTranslations();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return CommonBackground(
      child: isMobile ? _buildMobileLayout() : _buildWebLayout(),
    );
  }

  Widget _buildWebLayout() {
    return Padding(
      padding: EdgeInsets.all(40.widthMultiplier),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'SAVED WORDS',
                  style: CustomTextStyle.customW600(
                    color: AppColors.black100,
                    fontSize: 25,
                  ),
                ),
              ),
              Spacer(),
              _buildSearchBar(),
            ],
          ),
          16.verticalSpace,
          Expanded(
            child: BlocBuilder<SaveWordCubit, SaveWordState>(
              builder: (context, state) {
                final isloading = state.isLoading;
                final isEmpty = state.savedTranslations.isEmpty;
                return isloading
                    ? _buildCenteredContent(CommonFunctions.progressIndicator())
                    : isEmpty
                    ? _buildCenteredContent(
                      Text(
                        'No saved words yet',
                        style: CustomTextStyle.size16W400(),
                        textAlign: TextAlign.center,
                      ),
                    )
                    : CommonContainer(
                      color: AppColors.containerBg,
                      child: ListView.separated(
                        controller: _scrollController,
                        itemCount:
                            state.savedTranslations.length +
                            (state.isFetchingMore ? 1 : 0),
                        separatorBuilder: (context, index) => 12.verticalSpace,
                        itemBuilder: (context, index) {
                          if (index >= state.savedTranslations.length) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: 16.0.heightMultiplier,
                              ),
                              child: Center(
                                child: CommonFunctions.progressIndicator(),
                              ),
                            );
                          }

                          final translation = state.savedTranslations[index];
                          return SavedWordTile(
                            sourceLang: getFlagImage(
                              translation.sourceLang ?? '',
                            ),
                            targetLang: getFlagImage(
                              translation.targetLang ?? '',
                            ),
                            profileCubit: profileCubit,
                            sourceText: translation.originalText ?? '',
                            targetText: translation.translatedText ?? '',
                            examples: translation.examples ?? [],
                            translationId: translation.id ?? '',
                            isMobile: false,
                            isMarkedKnown: translation.markAsKnown ?? false,
                            translationData: translation,
                          );
                        },
                      ),
                    );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return BlocBuilder<SaveWordCubit, SaveWordState>(
      builder: (context, state) {
        final isLoading = state.isLoading;
        final isEmpty = state.savedTranslations.isEmpty;

        return Padding(
          padding: EdgeInsets.all(16.widthMultiplier),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Saved Words',
                style: CustomTextStyle.size18W500(color: AppColors.black100),
              ),
              16.verticalSpace,
              _buildSearchBar(),
              16.verticalSpace,
              Expanded(
                child:
                    isLoading
                        ? _buildCenteredContent(
                          CommonFunctions.progressIndicator(),
                        )
                        : isEmpty
                        ? _buildCenteredContent(
                          Text(
                            'No saved words yet',
                            style: CustomTextStyle.size16W400(),
                            textAlign: TextAlign.center,
                          ),
                        )
                        : ListView.separated(
                          controller: _scrollController,
                          itemCount:
                              state.savedTranslations.length +
                              (state.isFetchingMore ? 1 : 0),
                          separatorBuilder: (_, __) => 12.verticalSpace,
                          itemBuilder: (context, index) {
                            if (index >= state.savedTranslations.length) {
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 16.0),
                                child: Center(
                                  child: CommonFunctions.progressIndicator(),
                                ),
                              );
                            }

                            final translation = state.savedTranslations[index];

                            return SavedWordTile(
                              sourceLang: getFlagImage(
                                translation.sourceLang ?? '',
                              ),
                              targetLang: getFlagImage(
                                translation.targetLang ?? '',
                              ),
                              profileCubit: profileCubit,
                              sourceText: translation.originalText ?? '',
                              targetText: translation.translatedText ?? '',
                              examples: translation.examples ?? [],
                              translationId: translation.id ?? '',
                              isMarkedKnown: translation.markAsKnown ?? false,
                              isMobile: true,
                              translationData: translation,
                            );
                          },
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  String getFlagImage(String langCode) {
    final code = CountryCodeLang.getFlagCode(langCode);
    return 'https://flagcdn.com/w320/${code.toLowerCase()}.png';
  }

  Widget _buildSearchBar() {
    return SizedBox(
      width: kIsWeb ? 400.widthMultiplier : null,
      child: BlocBuilder<SaveWordCubit, SaveWordState>(
        builder: (context, state) {
          return CustomTextField(
            borderColor: const Color.fromRGBO(213, 226, 239, 1),
            prefixIconPadding: EdgeInsets.only(left: 10.widthMultiplier),
            prefixIcon: ImageLoader.assetSvg(
              AppImages.searchIcon,
              color: AppColors.greyShade,
            ),
            controller: TextEditingController(text: state.searchQuery)
              ..selection = TextSelection.fromPosition(
                TextPosition(offset: state.searchQuery.length),
              ),
            borderRadius: 12.radiusMultiplier,
            hintText: 'Search Saved Key Words...',
            useLabelText: false,
            onChanged: (value) => savewordcubit.search(value),
          );
        },
      ),
    );
  }

  Widget _buildCenteredContent(Widget child) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      alignment: Alignment.center,
      child: child,
    );
  }
}
