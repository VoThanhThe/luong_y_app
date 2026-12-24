import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/l10n_extension.dart';
import '../../core/router/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/app_text.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/toast.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String phoneNumber;

  const VerifyOtpScreen({super.key, required this.phoneNumber});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final _otpFocusNode = FocusNode();

  String _generatedOtp = '';

  @override
  void initState() {
    super.initState();
    // Tự động tạo và gửi mã OTP lần đầu khi vừa vào màn hình sau 1 giây
    Future.delayed(const Duration(milliseconds: 800), () {
      _sendNewOtpAndShowToast();
    });
  }

  // Hàm tạo 6 số ngẫu nhiên và hiển thị Toast từ trên xuống
  void _sendNewOtpAndShowToast() {
    if (!mounted) return;
    final random = Random();
    // Random 6 chữ số từ 100000 đến 999999
    _generatedOtp = (100000 + random.nextInt(900000)).toString();

    // Mô phỏng tin nhắn SMS, kèm nút tự điền mã
    Toast.show.info(
      context,
      context.l10n.otpYourCode(_generatedOtp),
      title: context.l10n.otpNewMessage,
      duration: const Duration(seconds: 4),
      actionLabel: context.l10n.quickFill,
      onAction: () {
        if (!mounted) return;
        _otpController.text = _generatedOtp;
        _verifyAndNavigate();
      },
    );
  }

  void _verifyAndNavigate() {
    if (_formKey.currentState!.validate()) {
      if (_otpController.text.trim() == _generatedOtp) {
        // Đúng mã -> Chuyển sang màn hình đặt lại mật khẩu mới
        context.push(AppRoutes.resetPassword);
      } else {
        Toast.show.error(context, context.l10n.otpIncorrect);
      }
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => _otpFocusNode.unfocus(),
      child: AppScaffold(
        title: l10n.verifyOtp,
        isShowBackButton: true,
        backgroundColor: AppColors.whiteColor,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(
                  l10n.otpSentToPhone(widget.phoneNumber),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColors.grayColor),
                ),
                const SizedBox(height: 24),

                // Ô nhập mã OTP
                CustomTextField(
                  label: l10n.otpCode,
                  hintText: l10n.otpHint,
                  controller: _otpController,
                  focusNode: _otpFocusNode,
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    // Khi người dùng nhập đủ 6 số, tự động kiểm tra luôn
                    if (value.length == 6) {
                      _verifyAndNavigate();
                    }
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.otpRequired;
                    }
                    if (value.length < 6) {
                      return l10n.otpLengthInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Gửi lại mã
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                      l10n.otpNotReceived,
                      style: TextStyle(color: Colors.grey),
                    ),
                    AppButton.text(
                      label: l10n.resend,
                      onPressed: _sendNewOtpAndShowToast,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      height: 0,
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Nút Xác thực
                AppButton(label: l10n.verify, onPressed: _verifyAndNavigate),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
