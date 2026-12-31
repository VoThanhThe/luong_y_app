import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/router/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/sample_data.dart';
import '../../shared/cubit/locale_cubit.dart';
import '../../shared/widgets/app_popup.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/app_modal.dart';
import '../../shared/widgets/app_text.dart';
import '../../shared/widgets/toast.dart';
import '../auth/providers/auth_provider.dart';
import 'widgets/custom_list_tile.dart';

class UtilitiesScreen extends StatelessWidget {
  const UtilitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final languageCode = context.watch<LocaleCubit>().state.languageCode;
    return AppScaffold(
      title: l10n.settings,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: 16 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppColors.whiteColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryDarkColor,
                            width: 2.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: CachedNetworkImage(
                            imageUrl:
                                'https://i.pinimg.com/736x/55/52/80/5552805b6263fc626e8cea195b98e00a.jpg',
                            width: 60,
                            height: 60,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  SampleData.userName,
                                  uppercase: true,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                                AppText(
                                  SampleData.userPhone,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppText(
                    l10n.settings,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: AppColors.whiteColor,
              child: Column(
                children: [
                  CustomListTile(
                    leadingIcon: Icons.language,
                    iconColor: AppColors.blueColor,
                    title: l10n.language,
                    trailingWidget: _menuText(switch (languageCode) {
                      'en' => l10n.english,
                      'zh' => l10n.chinese,
                      _ => l10n.vietnamese,
                    }),
                    onTap: () {
                      String selectedLanguage = languageCode;

                      AppModal.showSelectionModal(
                        context: context,
                        title: l10n.chooseLanguage,
                        confirmText: l10n.confirm,
                        children: [
                          StatefulBuilder(
                            builder: (context, setModalState) {
                              return Column(
                                children: [
                                  _buildLanguageOptionItem(
                                    title: l10n.vietnamese,
                                    isSelected: selectedLanguage == 'vi',
                                    onTap: () {
                                      setModalState(() {
                                        selectedLanguage = 'vi';
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  _buildLanguageOptionItem(
                                    title: l10n.english,
                                    isSelected: selectedLanguage == 'en',
                                    onTap: () {
                                      setModalState(() {
                                        selectedLanguage = 'en';
                                      });
                                    },
                                  ),
                                  const SizedBox(height: 12),
                                  _buildLanguageOptionItem(
                                    title: l10n.chinese,
                                    isSelected: selectedLanguage == 'zh',
                                    onTap: () {
                                      setModalState(() {
                                        selectedLanguage = 'zh';
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                        onConfirm: () {
                          context.read<LocaleCubit>().change(selectedLanguage);
                          Toast.show.success(
                            context,
                            context.l10n.changeLanguageSuccess,
                          );
                        },
                      );
                    },
                  ),
                  CustomListTile(
                    leadingIcon: Icons.verified_user,
                    iconColor: AppColors.primaryColor,
                    title: l10n.loginSecurity,
                    onTap: () {
                      // Xử lý đổi ngôn ngữ
                      context.push(AppRoutes.changePassword);
                    },
                  ),
                  CustomListTile(
                    leadingIcon: Icons.help,
                    iconColor: AppColors.orangeColor,
                    title: l10n.faq,
                    onTap: () {
                      context.push(AppRoutes.faq);
                    },
                  ),
                  CustomListTile(
                    leadingIcon: Icons.sentiment_satisfied_alt,
                    iconColor: AppColors.greenColor,
                    title: l10n.serviceFeedback,
                    onTap: () {
                      AppModal.showNormallyModal(
                        context: context,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                l10n.feedbackIntro,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.blackColor,
                                ),
                              ),
                              AppText(
                                l10n.feedbackChooseHospital,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.blackColor,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      AppPopup.showRatingDialog(
                                        context: context,
                                        title: l10n.feedbackQuestion,
                                        child: AppText(
                                          l10n.feedbackHelpsUs,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.blackColor,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        textNegativePressed: l10n.notSatisfied,
                                        textPositivePressed: l10n.satisfied,
                                        onNegativePressed: () {
                                          Navigator.pop(context);
                                          AppPopup.showRatingDialog(
                                            context: context,
                                            title: l10n.feedbackDisliked,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.grayLightColor
                                                    .withAlpha(
                                                      (0.5 * 255).toInt(),
                                                    ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: TextField(
                                                controller:
                                                    TextEditingController(),
                                                maxLines: 5,
                                                decoration: InputDecoration(
                                                  hintText:
                                                      l10n.feedbackShareMore,
                                                  hintStyle: TextStyle(
                                                    color: AppColors.grayColor,
                                                    fontSize: 14,
                                                  ),
                                                  border: InputBorder.none,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                        vertical: 10,
                                                        horizontal: 16,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            textNegativePressed: l10n.skip,
                                            textPositivePressed: l10n.send,
                                            onNegativePressed: () {
                                              Navigator.pop(context);
                                            },
                                            onPositivePressed: () {
                                              Navigator.pop(context);
                                              Toast.show.success(
                                                context,
                                                l10n.feedbackSent,
                                              );
                                            },
                                          );
                                        },
                                        onPositivePressed: () {
                                          Navigator.pop(context);
                                          AppPopup.showRatingDialog(
                                            context: context,
                                            title: l10n.feedbackLiked,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.grayLightColor
                                                    .withAlpha(
                                                      (0.5 * 255).toInt(),
                                                    ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: TextField(
                                                controller:
                                                    TextEditingController(),
                                                maxLines: 5,
                                                decoration: InputDecoration(
                                                  hintText:
                                                      l10n.feedbackShareMore,
                                                  hintStyle: TextStyle(
                                                    color: AppColors.grayColor,
                                                    fontSize: 14,
                                                  ),
                                                  border: InputBorder.none,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                        vertical: 10,
                                                        horizontal: 16,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            textNegativePressed: l10n.skip,
                                            textPositivePressed: l10n.send,
                                            onNegativePressed: () {
                                              Navigator.pop(context);
                                            },
                                            onPositivePressed: () {
                                              Navigator.pop(context);
                                              Toast.show.success(
                                                context,
                                                l10n.feedbackSent,
                                              );
                                            },
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.grayLightColor
                                            .withAlpha((0.5 * 255).toInt()),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: AppText(
                                        l10n.hoanMySaigonHospital,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.blackColor,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 8),
                                itemCount: 5,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  CustomListTile(
                    leadingIcon: Icons.info,
                    iconColor: AppColors.primaryColor,
                    title: l10n.appInformation,
                    onTap: () {
                      context.push(AppRoutes.appInfo);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              color: AppColors.whiteColor,
              child: CustomListTile(
                leadingIcon: Icons.exit_to_app,
                iconColor: AppColors.redColor,
                title: l10n.logOut,
                onTap: () {
                  // Đăng xuất
                  context.read<AuthProvider>().onLogout();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuText(String text) {
    return AppText(
      text,
      style: TextStyle(fontSize: 14, color: AppColors.blackColor),
    );
  }

  Widget _buildLanguageOptionItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade300,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.primaryColor : Colors.black87,
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.primaryColor, size: 20),
          ],
        ),
      ),
    );
  }
}
