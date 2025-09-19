import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/common_container.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/models/translation/country_code_lang.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/image_loader.dart';
import 'package:voca_voca/pages/practice/cubit/practice_cubit.dart';

class PracticeContainer1 extends StatelessWidget {
  const PracticeContainer1({super.key, this.translationData});
  final NewTranslationData? translationData;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;
    final practiceCubit = context.read<PracticeCubit>();
    return Expanded(
      child: CommonContainer(
        margin: EdgeInsets.symmetric(horizontal: 30.widthMultiplier),
        color: AppColors.containerBg,
        borderColor: AppColors.borderColor,
        child: BlocBuilder<PracticeCubit, PracticeState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (state.savedTranslations?.isNotEmpty == true &&
                    state.savedTranslations != null) ...[
                  Row(
                    children: [
                      ImageLoader.cachedNetworkImage(
                        getFlagImage(
                          state
                                  .savedTranslations?[state.currentWordCnt]
                                  .sourceLang ??
                              '',
                        ),
                        height: 30.heightMultiplier,
                        width: 30.widthMultiplier,
                      ),
                      Spacer(),
                      ClickableButton(
                        onTap: () {
                          practiceCubit.toggleExampleSentences();
                        },
                        child: ImageLoader.asset(
                          AppImages.frameIcon,
                          height: 20.heightMultiplier,
                          width: 20.widthMultiplier,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        controller:
                            practiceCubit.practiceContainerScrollController,
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: SelectableText(
                                state
                                        .savedTranslations?[state
                                            .currentWordCnt]
                                        .originalText ??
                                    '',
                                style: CustomTextStyle.size20W500(),
                              ),
                            ),
                            10.verticalSpace,
                            Visibility(
                              visible: state.showExapmpleSentences,
                              child: CommonContainer(
                                width: isMobile ? null : 500.widthMultiplier,
                                borderRadius: 12.radiusMultiplier,
                                color: AppColors.white100,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Example sentence:',
                                      style: CustomTextStyle.size13W500(
                                        color: AppColors.greyShade,
                                      ),
                                    ),
                                    ListView.separated(
                                      shrinkWrap: true,
                                      itemCount:
                                          translationData?.examples?.length ??
                                          state
                                              .savedTranslations?[state
                                                  .currentWordCnt]
                                              .examples
                                              ?.length ??
                                          0,
                                      physics: NeverScrollableScrollPhysics(),
                                      padding: EdgeInsets.only(
                                        top: 15.heightMultiplier,
                                      ),
                                      separatorBuilder:
                                          (context, index) => 12.verticalSpace,
                                      itemBuilder: (context, index) {
                                        final translation =
                                            translationData?.examples?[index] ??
                                            state
                                                .savedTranslations?[state
                                                    .currentWordCnt]
                                                .examples?[index];
                                        return Row(
                                          children: [
                                            ImageLoader.asset(
                                              AppImages.starIcon,
                                              color: AppColors.black100,
                                              height: 17.heightMultiplier,
                                              width: 17.widthMultiplier,
                                            ),
                                            4.horizontalSpace,
                                            Flexible(
                                              child: SelectableText(
                                                textAlign: TextAlign.justify,
                                                '"$translation"',
                                                style:
                                                    CustomTextStyle.size12W500(
                                                      color:
                                                          AppColors.textColor1,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      textAlign: TextAlign.center,
                      'No saved translations found',
                      style: CustomTextStyle.size16W500(),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  String getFlagImage(String langCode) {
    final code = CountryCodeLang.getFlagCode(langCode);
    return 'https://flagcdn.com/w320/${code.toLowerCase()}.png';
  }
}
