import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:voca_voca/components/common_widgets/common_container.dart';
import 'package:voca_voca/components/common_widgets/custom_button.dart';
import 'package:voca_voca/core/navigator/app_pages.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';
import 'package:voca_voca/pages/home/cubit/home_cubit.dart';
import 'package:voca_voca/pages/profile/cubit/profile_cubit.dart';
import 'package:voca_voca/pages/saved_word/cubit/save_word_cubit.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String translationid;
  final ProfileCubit profileCubit;
  const DeleteConfirmationDialog({
    super.key,
    required this.translationid,
    required this.profileCubit,
  });

  static Future showDeleteConfirmationDialog({
    required BuildContext context,
    required String translationid,
    required ProfileCubit profileCubit,
  }) async {
    return showDialog(
      context: context,
      builder:
          (context) => DeleteConfirmationDialog(
            translationid: translationid,
            profileCubit: profileCubit,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final savedwordcubit = context.read<SaveWordCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: 5.widthMultiplier,
            vertical: 40.heightMultiplier,
          ),

          titlePadding: EdgeInsets.symmetric(
            horizontal: 20.widthMultiplier,
            vertical: 20.heightMultiplier,
          ),
          contentPadding: const EdgeInsets.all(0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.radiusMultiplier),
          ),
          backgroundColor: AppColors.white100,
          title: SizedBox(
            width: double.infinity,

            child: Text('Delete Confirmation'),
          ),
          content: CommonContainer(
            padding: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.widthMultiplier),
              child: SizedBox(
                height: 150.heightMultiplier,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Are you sure you want to delete the word',
                      style: CustomTextStyle.customW500(
                        color: AppColors.white25,
                      ),
                    ),

                    Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onTap: () {
                              context.pop();
                            },
                            backgroundColor: AppColors.white100,
                            text: 'Cancel',
                            textStyle: CustomTextStyle.customW500(
                              color: AppColors.primary3,
                            ),
                            borderColor: AppColors.primary3,
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: CustomButton(
                            onTap: () async {
                              await savedwordcubit.deleteTranslation(
                                translationid,
                              );
                              profileCubit.fetchStatistics();
                              Pages.appRouter.pop();
                            },
                            text: 'Delete',
                            textStyle: CustomTextStyle.customW500(
                              color: AppColors.white100,
                            ),
                            borderColor: AppColors.primary3,
                          ),
                        ),
                      ],
                    ),
                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
