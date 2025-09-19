import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voca_voca/components/common/common_functions.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/common_enums.dart';
import 'package:voca_voca/pages/dashboard/cubit/dashboard_cubit.dart';
import 'package:voca_voca/pages/home/cubit/home_cubit.dart';
import 'package:voca_voca/pages/practice/cubit/practice_cubit.dart';
import 'package:voca_voca/pages/practice/widgets/linear_progress_indicator_with_gradient.dart';
import 'package:voca_voca/pages/practice/widgets/practice_container_1.dart';
import 'package:voca_voca/pages/profile/cubit/profile_cubit.dart';
import 'package:voca_voca/pages/saved_word/cubit/save_word_cubit.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key, this.id});
  final String? id;

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  late PracticeCubit practiceCubit;
  late DashboardCubit dashboardCubit;
  late HomeCubit homeCubit;
  late ProfileCubit profileCubit;
  @override
  initState() {
    super.initState();
    dashboardCubit = context.read<DashboardCubit>();
    practiceCubit = context.read<PracticeCubit>();
    homeCubit = context.read<HomeCubit>();
    profileCubit = context.read<ProfileCubit>();
    if (widget.id?.isEmpty == true || widget.id == null) {
      practiceCubit.init();
    } else {
      practiceCubit.fetchSavedWordForPractice(id: widget.id ?? '');
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final isMobile = MediaQuery.of(context).size.width < 600;
    final practiceCubit = context.read<PracticeCubit>();
    final savedWordCubit = context.read<SaveWordCubit>();
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar:
            !kIsWeb
                ? AppBar(
                  leading: SizedBox.shrink(),
                  foregroundColor: AppColors.whitebackground,
                  backgroundColor: AppColors.whitebackground,
                  centerTitle: true,
                  title: Text('Practice', style: CustomTextStyle.size18W500()),
                )
                : null,
        backgroundColor:
            kIsWeb ? AppColors.white100 : AppColors.whitebackground,
        body: Container(
          padding:
              !isMobile
                  ? EdgeInsets.all(40.widthMultiplier)
                  : EdgeInsets.symmetric(horizontal: 17.5.widthMultiplier),
          child: BlocBuilder<PracticeCubit, PracticeState>(
            builder: (context, state) {
              if (state.savedWrodApiStatus == ApiStatus.loading) {
                return CommonFunctions.progressIndicator();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMobile) ...[
                    Align(
                      alignment: kIsWeb ? Alignment.topLeft : Alignment.center,
                      child: Text.rich(
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        TextSpan(
                          children: [
                            if (widget.id?.isEmpty == true || widget.id == null)
                              TextSpan(
                                text: 'PRACTICE',

                                style: CustomTextStyle.customW600(
                                  color: AppColors.black100,
                                  fontSize: 25,
                                ),
                              )
                            else ...[
                              TextSpan(
                                text: 'PRACTICING WORD',
                                style: CustomTextStyle.size16W500(
                                  color: AppColors.black100,
                                ),
                              ),
                              TextSpan(
                                text:
                                    ' ${state.savedTranslations?[state.currentWordCnt].originalText ?? ''}',
                                style: CustomTextStyle.size16W500(
                                  color: AppColors.primary3,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                  20.verticalSpace,
                  if (state.savedTranslations?.isNotEmpty == true &&
                      state.savedTranslations != null &&
                      (widget.id == null ||
                          widget.id?.isNotEmpty == false)) ...[
                    Text(
                      '${state.currentWordCnt + 1} word of ${state.totalMarkAsKnownData}',
                      style: CustomTextStyle.size12W400(),
                    ),
                  ] else ...[
                    if (widget.id?.isEmpty == true || widget.id == null)
                      Text('0 word of 0', style: CustomTextStyle.size12W400()),
                  ],
                  if (widget.id?.isEmpty == true || widget.id == null) ...[
                    15.verticalSpace,
                    LinearProgressIndicatorWithGradient(
                      percentage: state.wordProgressPercent ?? 0,
                    ),
                  ],
                  38.verticalSpace,
                  PracticeContainer1(),
                  70.verticalSpace,
                  if (size.width < 600)
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            width: 250.widthMultiplier,
                            onTap: () async {
                              practiceCubit.markAsKnown(
                                id:
                                    state
                                        .savedTranslations![state
                                            .currentWordCnt]
                                        .id ??
                                    '',
                                isPractice: widget.id?.isNotEmpty == true,
                              );
                              if (widget.id?.isNotEmpty == true) {
                                dashboardCubit.newChangeTab(index: 2);
                              }
                              await savedWordCubit.refreshTranslations();
                              profileCubit.fetchStatistics();
                            },
                            text: 'Mark as known',
                            radius: 8.radiusMultiplier,
                            height: 50.heightMultiplier,
                            textStyle: CustomTextStyle.size12W500(
                              color: AppColors.white100,
                            ),
                            borderColor: AppColors.transperent,
                          ),
                        ),
                        8.horizontalSpace,
                        Expanded(
                          child: CustomButton(
                            onTap: () {
                              practiceCubit.onNextWordTap();
                            },
                            text: 'Next',
                            radius: 8.radiusMultiplier,
                            height: 50.heightMultiplier,
                            textStyle: CustomTextStyle.size12W500(
                              color: AppColors.primary3,
                            ),
                            backgroundColor: AppColors.white100,
                            borderColor: AppColors.primary3,
                          ),
                        ),
                      ],
                    ),

                  if (size.width > 600)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomButton(
                          width: 250.widthMultiplier,
                          onTap: () async {
                            await practiceCubit.markAsKnown(
                              id:
                                  state
                                      .savedTranslations![state.currentWordCnt]
                                      .id ??
                                  '',
                              isPractice: widget.id?.isNotEmpty == true,
                            );
                            await savedWordCubit.refreshTranslations();
                            await profileCubit.fetchStatistics();
                          },
                          text: 'Mark as known',
                          radius: 8.radiusMultiplier,
                          height: 50.heightMultiplier,
                          textStyle: CustomTextStyle.size12W500(
                            color: AppColors.white100,
                          ),
                          borderColor: AppColors.transperent,
                        ),
                        8.horizontalSpace,
                        CustomButton(
                          onTap: () {
                            practiceCubit.onNextWordTap();
                          },
                          width: 250.widthMultiplier,
                          text: 'Next',
                          radius: 8.radiusMultiplier,
                          height: 50.heightMultiplier,
                          textStyle: CustomTextStyle.size12W500(
                            color: AppColors.primary3,
                          ),
                          backgroundColor: AppColors.white100,
                          borderColor: AppColors.primary3,
                        ),
                      ],
                    ),

                  30.verticalSpace,

                  Visibility(
                    visible: (state.currentWordCnt) >= 1,
                    child: ClickableButton(
                      onTap: () {
                        practiceCubit.onBackTap();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.arrow_back, size: 13.widthMultiplier),
                          Text(
                            'Back',
                            style: CustomTextStyle.size13W500().copyWith(
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  30.verticalSpace,
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
