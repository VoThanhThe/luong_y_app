import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/app_text.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _phoneFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Trạng thái kiểm tra tiêu chí bảo mật mật khẩu
  bool _hasLength = false;
  bool _hasUpperCase = false;
  bool _hasLowerCase = false;
  bool _hasSpecialChar = false;

  void _validatePasswordCriteria(String value) {
    setState(() {
      _hasLength = value.length >= 6 && value.length <= 19;
      _hasUpperCase = value.contains(RegExp(r'[A-Z]'));
      _hasLowerCase = value.contains(RegExp(r'[a-z]'));
      _hasSpecialChar = value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'));
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _unFocusAll() {
    _phoneFocusNode.unfocus();
    _passwordFocusNode.unfocus();
    _confirmPasswordFocusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => _unFocusAll(),
      child: AppScaffold(
        title: l10n.createAccount,
        isShowBackButton: true,
        backgroundColor: AppColors.grayLightColor,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(
                  l10n.registerSubtitle,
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
                ),
                const SizedBox(height: 16),

                // Ô nhập Mật khẩu
                CustomTextField(
                  label: l10n.password,
                  hintText: l10n.passwordCreateHint,
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  obscureText: _obscurePassword,
                  isPassword: true,
                  onTogglePassword: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  onChanged: _validatePasswordCriteria,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.passwordRequired;
                    }
                    if (!_hasLength ||
                        !_hasUpperCase ||
                        !_hasLowerCase ||
                        !_hasSpecialChar) {
                      return l10n.passwordTooWeak;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Ô nhập Lại Mật khẩu
                CustomTextField(
                  label: l10n.confirmPassword,
                  hintText: l10n.confirmPasswordHint,
                  controller: _confirmPasswordController,
                  focusNode: _confirmPasswordFocusNode,
                  obscureText: _obscureConfirmPassword,
                  isPassword: true,
                  onTogglePassword: () {
                    setState(() {
                      _obscureConfirmPassword = !_obscureConfirmPassword;
                    });
                  },
                  onChanged: (t) {
                    setState(() {});
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.confirmPasswordRequired;
                    }
                    // Đã sửa: Kiểm tra nếu khác với mật khẩu chính thì báo lỗi
                    if (value.trim() != _passwordController.text.trim()) {
                      return l10n.confirmPasswordIncorrect;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Khối hiển thị thời gian thực các tiêu chí bảo mật mật khẩu
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        l10n.passwordRequirements,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                          fontFamily: 'Itim',
                        ),
                      ),
                      const SizedBox(height: 6),
                      _buildRequirementRow(l10n.passwordRuleLength, _hasLength),
                      _buildRequirementRow(
                        l10n.passwordRuleUppercase,
                        _hasUpperCase,
                      ),
                      _buildRequirementRow(
                        l10n.passwordRuleLowercase,
                        _hasLowerCase,
                      ),
                      _buildRequirementRow(
                        l10n.passwordRuleSpecial,
                        _hasSpecialChar,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    children: [
                      TextSpan(
                        text: l10n.termsPrefix,
                        style: TextStyle(color: AppColors.grayColor),
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Xử lý khi bấm vào Điều khoản
                          },
                        text: l10n.termsAndConditions,
                        style: TextStyle(
                          color: AppColors.blackColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(
                        text: l10n.termsConjunction,
                        style: TextStyle(color: AppColors.grayColor),
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Xử lý khi bấm vào Điều khoản
                          },
                        text: l10n.privacyPolicy,
                        style: TextStyle(
                          color: AppColors.blackColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Nút Đăng ký
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          (_phoneController.text.trim().isNotEmpty &&
                              _passwordController.text.trim().isNotEmpty &&
                              _confirmPasswordController.text.trim().isNotEmpty)
                          ? AppColors.primaryColor
                          : AppColors.grayColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed:
                        (_phoneController.text.trim().isNotEmpty &&
                            _passwordController.text.trim().isNotEmpty &&
                            _confirmPasswordController.text.trim().isNotEmpty)
                        ? () {
                            if (_formKey.currentState!.validate()) {
                              // Xử lý logic đăng ký tài khoản thành công
                            }
                          }
                        : null,
                    child: AppText(
                      l10n.signUp,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequirementRow(String text, bool isMet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(
            isMet ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 16,
            color: isMet ? AppColors.primaryColor : Colors.grey,
          ),
          const SizedBox(width: 8),
          AppText(
            text,
            style: TextStyle(
              fontSize: 12,
              color: isMet ? AppColors.primaryColor : Colors.grey.shade600,
              fontWeight: isMet ? FontWeight.w500 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
