import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/localization/l10n_extension.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/app_text.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.appointments,
      backgroundColor: AppColors.whiteColor,
      action: IconButton(
        icon: const Icon(Icons.add_circle, color: Colors.white, size: 36),
        onPressed: () {
          // Thêm hành động khi nhấn nút thêm lịch hẹn
          // Ví dụ: Điều hướng đến màn hình tạo lịch hẹn mới
          // Navigator.of(context).push(MaterialPageRoute(builder: (context) => CreateAppointmentScreen()));
        },
      ),
      body: Center(child: AppText(l10n.appointmentsPlaceholder)),
    );
  }
}
