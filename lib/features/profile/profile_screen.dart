import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_text.dart';
import 'providers/profile_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_item.dart';
import 'widgets/profile_custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ChangeNotifierProvider(
      create: (_) => ProfileProvider(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: Consumer<ProfileProvider>(
          builder: (context, viewModel, child) {
            return NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification scrollInfo) {
                viewModel.handleScroll(scrollInfo);
                return false;
              },
              child: Stack(
                children: [
                  // Nội dung cuộn
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        const ProfileHeader(),

                        // Menu Thông tin
                        Container(
                          color: AppColors.whiteColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: AppText(
                                  l10n.information,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              ProfileMenuItem(
                                icon: Icons.account_circle_outlined,
                                title: l10n.accountInformation,
                                onTap: viewModel.onAccountInfoTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.monitor_heart_outlined,
                                title: l10n.healthMetrics,
                                onTap: viewModel.onHealthMetricsTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.assignment_outlined,
                                title: l10n.medicalRecords,
                                onTap: viewModel.onMedicalRecordsTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.description_outlined,
                                title: l10n.periodicHealthCheck,
                                onTap: viewModel.onPeriodicHealthCheckTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.medical_services_outlined,
                                title: l10n.labResults,
                                onTap: viewModel.onLabResultsTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.topic_outlined,
                                title: l10n.dischargePapers,
                                onTap: viewModel.onDischargePapersTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.calendar_today_outlined,
                                title: l10n.recordSharing,
                                onTap: viewModel.onShareManagementTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.upload_file_outlined,
                                title: l10n.uploadedDocuments,
                                onTap: viewModel.onUploadedFilesTap,
                              ),
                              ProfileMenuItem(
                                icon: Icons.pending_actions_outlined,
                                title: l10n.examinationQueue,
                                onTap: viewModel.onQueueTap,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Lịch sử đã đặt gần đây
                        Container(
                          width: double.infinity,
                          color: AppColors.whiteColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: AppText(
                                  l10n.recentBookings,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Center(
                                child: AppText(
                                  l10n.noBookingHistory,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.grayDarkColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Hồ sơ người thân
                        Container(
                          width: double.infinity,
                          color: AppColors.whiteColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: AppText(
                                  l10n.relativeProfiles,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: AppColors.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Center(
                                child: CupertinoButton(
                                  onPressed: viewModel.onAddRelativeProfile,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryDarkColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      l10n.addProfile.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: AppColors.whiteColor,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),

                  // Custom AppBar phía trên
                  ProfileCustomAppBar(show: viewModel.showCustomAppBar),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
