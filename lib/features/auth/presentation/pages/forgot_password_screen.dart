import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/app_button.dart';
import 'verify_otp_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _phoneFocusNode = FocusNode();

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    super.dispose();
  }

  void _unFocusAll() {
    _phoneFocusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: _unFocusAll,
      child: AppScaffold(
        title: l10n.forgotPassword,
        isShowBackButton: true,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(
                  l10n.forgotPasswordSubtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColors.grayColor),
                ),
                const SizedBox(height: 24),

                // Ô nhập Số điện thoại
                CustomTextField(
                  label: l10n.phoneNumber,
                  hintText: l10n.phoneNumberHint,
                  controller: _phoneController,
                  focusNode: _phoneFocusNode,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.phoneNumberRequired;
                    }
                    if (value.length < 10) {
                      return l10n.phoneNumberInvalid;
                    }
                    return null;
                  },
                  onChanged: (value) {
                    setState(() => {});
                  },
                ),
                const SizedBox(height: 30),

                // Nút Tiếp tục -> Chuyển sang màn hình VerifyOtpScreen
                AppButton(
                  label: l10n.continueAction,
                  onPressed: _phoneController.text.trim().isEmpty
                      ? null
                      : () {
                          if (_formKey.currentState!.validate()) {
                            // Chuyển sang màn hình xác thực OTP và truyền kèm số điện thoại
                            context.push(
                              AppRoutes.verifyOtp,
                              extra: VerifyOtpArgs(
                                phoneNumber: _phoneController.text.trim(),
                                purpose: OtpPurpose.resetPassword,
                              ),
                            );
                          }
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
