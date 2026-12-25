import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/toast.dart';

/// Luồng đã mở màn OTP, quyết định đi đâu sau khi nhập đúng mã.
enum OtpPurpose { register, resetPassword }

/// Dữ liệu truyền qua `extra` khi mở [VerifyOtpScreen].
class VerifyOtpArgs {
  const VerifyOtpArgs({required this.phoneNumber, required this.purpose});

  final String phoneNumber;
  final OtpPurpose purpose;
}

class VerifyOtpScreen extends StatefulWidget {
  final String phoneNumber;
  final OtpPurpose purpose;

  const VerifyOtpScreen({
    super.key,
    required this.phoneNumber,
    required this.purpose,
  });

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  static const _otpLength = 6;
  final _otpController = PinInputController();

  String _generatedOtp = '';

  /// Tự giữ cờ này vì package xoá `hasError` trước khi báo focus.
  bool _isOtpWrong = false;

  @override
  void initState() {
    super.initState();
    _otpController.focusNode.addListener(_clearWrongOtpOnFocus);
    // Tự động tạo và gửi mã OTP lần đầu khi vừa vào màn hình sau 1 giây
    Future.delayed(const Duration(milliseconds: 800), () {
      _sendNewOtpAndShowToast();
    });
  }

  /// Mã sai: chạm vào ô là xoá hết để nhập lại từ đầu.
  /// Không dùng `onTap` của ô OTP vì package không gọi khi đang bật dán mã.
  void _clearWrongOtpOnFocus() {
    if (_otpController.hasFocus && _isOtpWrong) {
      _isOtpWrong = false;
      _otpController.clear();
    }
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
        // Đủ số thì ô OTP tự gọi onCompleted để xác thực. Phải xoá trước vì
        // onCompleted chỉ chạy khi số ký tự tăng lên đủ 6.
        _otpController
          ..clear()
          ..text = _generatedOtp;
      },
    );
  }

  void _verifyAndNavigate() {
    if (_formKey.currentState!.validate()) {
      _isOtpWrong = _otpController.text.trim() != _generatedOtp;
      if (!_isOtpWrong) {
        _onVerified();
      } else {
        _otpController.triggerError();
        Toast.show.error(context, context.l10n.otpIncorrect);
      }
    }
  }

  void _onVerified() {
    switch (widget.purpose) {
      case OtpPurpose.register:
        Toast.show.success(context, context.l10n.registerSuccess);
        context.go(AppRoutes.login);
      case OtpPurpose.resetPassword:
        // Thay màn OTP để back không về lại mã đã dùng.
        context.pushReplacement(AppRoutes.resetPassword);
    }
  }

  @override
  void dispose() {
    _otpController.focusNode.removeListener(_clearWrongOtpOnFocus);
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => _otpController.unfocus(),
      child: AppScaffold(
        title: l10n.verifyOtp,
        isShowBackButton: true,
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
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 24),

                // Ô nhập mã OTP
                _buildOtpField(),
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

  Widget _buildOtpField() {
    final l10n = context.l10n;
    const spacing = 8.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        // Thu nhỏ ô trên máy hẹp để đủ 6 ô không bị tràn.
        final cellWidth = min(
          56.0,
          (constraints.maxWidth - spacing * (_otpLength - 1)) / _otpLength,
        );
        return Center(
          child: MaterialPinFormField(
            length: _otpLength,
            pinController: _otpController,
            semanticLabel: '${l10n.otpCode}. ${l10n.otpHint}',
            autovalidateMode: AutovalidateMode.onUserInteractionIfError,
            onCompleted: (_) => _verifyAndNavigate(),
            validator: (value) {
              if (value == null || value.isEmpty) return l10n.otpRequired;
              if (value.length < _otpLength) return l10n.otpLengthInvalid;
              return null;
            },
            formErrorStyle: TextStyle(fontSize: 12, color: AppColors.redColor),
            theme: MaterialPinTheme(
              shape: MaterialPinShape.outlined,
              cellSize: Size(cellWidth, 64),
              spacing: spacing,
              borderRadius: BorderRadius.circular(12),
              fillColor: AppColors.whiteColor,
              focusedFillColor: AppColors.whiteColor,
              filledFillColor: AppColors.primaryColor.withValues(alpha: 0.08),
              borderColor: AppColors.grayColor,
              focusedBorderColor: AppColors.primaryColor,
              filledBorderColor: AppColors.primaryColor,
              errorColor: AppColors.redColor,
              errorFillColor: AppColors.redColor.withValues(alpha: 0.08),
              errorBorderColor: AppColors.redColor,
              cursorColor: AppColors.primaryColor,
              textStyle: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.blackColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
