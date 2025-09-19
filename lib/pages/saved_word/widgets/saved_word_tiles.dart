import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/clickable_button.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/core/constants/app_images.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/core/utils/image_loader.dart';
import 'package:voca_voca/pages/dashboard/cubit/dashboard_cubit.dart';
import 'package:voca_voca/pages/profile/cubit/profile_cubit.dart';
import 'package:voca_voca/pages/saved_word/cubit/save_word_cubit.dart';
import 'package:voca_voca/pages/saved_word/widgets/delete_confirmation_dialog.dart';

class SavedWordTile extends StatefulWidget {
  final String translationId;
  final String sourceLang;
  final String targetLang;
  final String sourceText;
  final String targetText;
  final bool isMobile;
  final bool? isExpanded;
  final bool? isMarkedKnown;
  final List<String> examples;
  final NewTranslationData? translationData;
  final ProfileCubit profileCubit;

  const SavedWordTile({
    super.key,
    required this.translationId,
    required this.sourceLang,
    required this.targetLang,
    required this.sourceText,
    required this.targetText,
    this.isMobile = false,
    this.isExpanded = false,
    this.isMarkedKnown = false,
    required this.examples,
    this.translationData,
    required this.profileCubit,
  });

  @override
  State<SavedWordTile> createState() => _SavedWordTileState();
}

class _SavedWordTileState extends State<SavedWordTile> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    final DashboardCubit dashboardCubit = context.read<DashboardCubit>();
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Container(
      padding:
          isMobile
              ? EdgeInsets.symmetric(
                horizontal: 16.widthMultiplier,
                vertical: 8.heightMultiplier,
              )
              : EdgeInsets.symmetric(horizontal: 16.widthMultiplier),
      decoration: BoxDecoration(
        color:
            kIsWeb
                ? AppColors.white100.withValues(alpha: 0.5)
                : AppColors.containerBg,
        borderRadius: BorderRadius.circular(12.radiusMultiplier),
      ),
      child:
          widget.isMobile
              ? _buildMobileContent(dashBoardCubit: dashboardCubit)
              : _buildWebContentt(),
    );
  }

  Widget _buildWebContentt() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.widthMultiplier,
        vertical: 12.heightMultiplier,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.isMarkedKnown ?? false) ...[
            8.verticalSpace,
            Row(
              children: [
                Text(
                  'Marked as known',
                  style: CustomTextStyle.size10W400(color: AppColors.primary3),
                ),
                4.horizontalSpace,
                Icon(Icons.check, size: 16, color: AppColors.primary3),
              ],
            ),
          ],
          Row(
            children: [
              ImageLoader.cachedNetworkImage(
                widget.sourceLang,
                height: 20.heightMultiplier,
                width: 20.widthMultiplier,
              ),
              8.horizontalSpace,
              Expanded(
                child: SelectableText(
                  widget.sourceText,
                  style: CustomTextStyle.customW500(fontSize: 14),
                ),
              ),
              8.horizontalSpace,
              ImageLoader.cachedNetworkImage(
                widget.targetLang,
                height: 20.heightMultiplier,
                width: 20.widthMultiplier,
              ),
              8.horizontalSpace,
              Expanded(
                child: SelectableText(
                  selectionColor: AppColors.primary3,
                  widget.targetText,
                  style: CustomTextStyle.customW500(fontSize: 14),
                ),
              ),
              16.horizontalSpace,
              ClickableButton(
                onTap: () {
                  DeleteConfirmationDialog.showDeleteConfirmationDialog(
                    translationid: widget.translationId,
                    context: context,
                    profileCubit: widget.profileCubit,
                  );
                },
                child: Row(
                  children: [
                    Text(
                      'Delete',
                      style: CustomTextStyle.customW500(
                        fontSize: 13,
                        color: Colors.red,
                      ),
                    ),
                    4.horizontalSpace,
                    ImageLoader.asset(
                      AppImages.deleteIcon,
                      color: AppColors.red,
                      height: 25.heightMultiplier,
                      width: 25.widthMultiplier,
                    ),
                  ],
                ),
              ),
              16.horizontalSpace,

              8.horizontalSpace,
              if (widget.isMarkedKnown == false)
                CustomButton(
                  backgroundColor: AppColors.savedcontainer,
                  borderColor: AppColors.primary3,
                  borderGradientColors: AppColors.buttonGradient,
                  textGradientColors: AppColors.buttonGradient,
                  borderWidth: 1.widthMultiplier,
                  radius: 6.radiusMultiplier,
                  height: 32.heightMultiplier,
                  width: 100.widthMultiplier,
                  padding: EdgeInsets.symmetric(horizontal: 12.widthMultiplier),
                  text: 'Practice',
                  textStyle: CustomTextStyle.customW500(
                    fontSize: 14,
                    color: AppColors.primary3,
                  ),
                  onTap: () {
                    context.pushNamed(
                      Routes.practiceWordByIdPath,
                      pathParameters: {'id': widget.translationId},
                    );
                  },
                )
              else
                SizedBox(width: 100.widthMultiplier),
            ],
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? 'Show less' : 'Show more',
                  style: CustomTextStyle.size12W400(color: AppColors.greyShade),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.greyShade,
                  size: 28.heightMultiplier,
                  weight: 400,
                ),
              ),
            ],
          ),

          if (isExpanded) ...[
            8.verticalSpace,
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Example sentence:',
                    style: CustomTextStyle.customW400(
                      fontSize: 14,
                      color: AppColors.greyShade,
                    ),
                  ),
                  8.verticalSpace,
                  ...widget.examples.map((example) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 8.heightMultiplier),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ImageLoader.asset(
                            AppImages.starIcon,
                            height: 18.heightMultiplier,
                            width: 18.widthMultiplier,
                          ),
                          4.horizontalSpace,
                          Expanded(
                            child: Text(
                              example,
                              style: CustomTextStyle.customW400(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMobileContent({required DashboardCubit dashBoardCubit}) {
    final savedwordcubit = context.read<SaveWordCubit>();
    return Theme(
      data: Theme.of(context).copyWith(
        hoverColor: AppColors.transperent,
        splashColor: AppColors.transperent,
        highlightColor: AppColors.transperent,
      ),
      child: ExpansionTile(
        key: ValueKey(isExpanded),
        initiallyExpanded: isExpanded,
        tilePadding: EdgeInsets.zero,
        childrenPadding: EdgeInsets.zero,
        showTrailingIcon: false,
        onExpansionChanged: (value) {
          setState(() {
            isExpanded = !isExpanded;
          });
        },

        shape: const Border(),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.isMarkedKnown ?? false) ...[
              8.verticalSpace,
              Row(
                children: [
                  Text(
                    'Marked as known',
                    style: CustomTextStyle.size10W400(
                      color: AppColors.primary3,
                    ),
                  ),
                  4.horizontalSpace,
                  Icon(Icons.check, size: 16, color: AppColors.primary3),
                ],
              ),
            ],
            4.verticalSpace,
            Row(
              children: [
                ImageLoader.cachedNetworkImage(
                  widget.sourceLang,
                  height: 20.heightMultiplier,
                  width: 20.widthMultiplier,
                ),
                8.horizontalSpace,
                Expanded(
                  child: Text(
                    widget.sourceText,
                    style: CustomTextStyle.size14W500(),
                  ),
                ),
                if (widget.isMarkedKnown == false)
                  CustomButton(
                    backgroundColor: AppColors.containerBg,
                    width: 90.widthMultiplier,
                    height: 30.heightMultiplier,
                    borderGradientColors: AppColors.buttonGradient,
                    textGradientColors: AppColors.buttonGradient,
                    textStyle: CustomTextStyle.size12W500(
                      color: AppColors.primary3,
                    ),
                    text: 'Practice',

                    radius: 4.radiusMultiplier,
                    borderWidth: 1.widthMultiplier,
                    borderColor: AppColors.primary3,
                    onTap: () {
                      dashBoardCubit.newChangeTab(
                        index: 4,
                        id: widget.translationId,
                      );
                    },
                  ),
              ],
            ),

            8.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ImageLoader.cachedNetworkImage(
                  widget.targetLang,
                  height: 20.heightMultiplier,
                  width: 20.widthMultiplier,
                ),
                8.horizontalSpace,
                Expanded(
                  child: Text(
                    widget.targetText,
                    style: CustomTextStyle.size14W400(),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    savedwordcubit.deleteTranslation(widget.translationId);
                  },
                  icon: ImageLoader.asset(
                    AppImages.deleteIcon,
                    height: 25.heightMultiplier,
                    width: 25.widthMultiplier,
                  ),
                ),
                25.horizontalSpace,
                isExpanded == false
                    ? ClickableButton(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: ImageLoader.assetSvg(
                        AppImages.downIcon,
                        height: 25.heightMultiplier,
                        width: 25.widthMultiplier,
                      ),
                    )
                    : ClickableButton(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },

                      child: Center(
                        child: ImageLoader.assetSvg(
                          AppImages.upIcon,
                          height: 25.heightMultiplier,
                          width: 25.widthMultiplier,
                        ),
                      ),
                    ),
              ],
            ),
          ],
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Example sentence:',
                  style: CustomTextStyle.size12W400(color: AppColors.greyShade),
                ),
                8.verticalSpace,
                ...widget.examples.map(
                  (example) => Padding(
                    padding: EdgeInsets.only(bottom: 8.heightMultiplier),
                    child: Row(
                      children: [
                        ImageLoader.asset(
                          AppImages.starIcon,
                          height: 20.heightMultiplier,
                          width: 20.widthMultiplier,
                        ),
                        8.horizontalSpace,
                        Expanded(
                          child: Text(
                            '"$example"',
                            style: CustomTextStyle.customW400(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
