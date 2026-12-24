import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:luong_y_app/shared/widgets/custom_text_field.dart';
import 'data/datasources/auth_remote_data_source.dart';
import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_images.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/f_core_image.dart';
import '../../shared/widgets/app_text.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';
import 'providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  final _phoneFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  void _onFocusAll() {
    _phoneFocusNode.unfocus();
    _passwordFocusNode.unfocus();
  }

  String _errorText(AppLocalizations l10n, AuthException? error) {
    final message = error?.message;
    if (message != null && message.isNotEmpty) return message;
    return switch (error?.type) {
      AuthErrorType.network => l10n.connectionFailed,
      AuthErrorType.invalidResponse => l10n.invalidServerResponse,
      AuthErrorType.rejected || null => l10n.signInFailed,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => _onFocusAll(),
      child: AppScaffold(
        title: l10n.signIn,
        isShowBackButton: true,
        backgroundColor: AppColors.grayLightColor,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FCoreImage(AppImages.imgMedicine, height: 200),
                const SizedBox(height: 10),
                AppText(
                  l10n.welcomeBack,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.grayDarkColor,
                  ),
                ),
                const SizedBox(height: 6),
                AppText(
                  l10n.signInSubtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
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
                  onChanged: (t) {
                    setState(() => {});
                  },
                ),
                const SizedBox(height: 16),

                // Ô nhập Mật khẩu
                CustomTextField(
                  label: l10n.password,
                  hintText: l10n.passwordHint,
                  controller: _passwordController,
                  focusNode: _passwordFocusNode,
                  obscureText: _obscurePassword,
                  isPassword: true,
                  onTogglePassword: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.passwordRequired;
                    }
                    return null;
                  },
                  onChanged: (t) {
                    setState(() => {});
                  },
                ),
                const SizedBox(height: 30),

                // Nút Đăng nhập
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            (_phoneController.text.trim().isNotEmpty &&
                                _passwordController.text.trim().isNotEmpty)
                            ? AppColors.primaryColor
                            : AppColors.grayColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: auth.isLoading
                          ? null
                          : (_phoneController.text.trim().isNotEmpty &&
                                _passwordController.text.trim().isNotEmpty)
                          ? () async {
                              if (_formKey.currentState!.validate()) {
                                final success = await auth.onLogin(
                                  username: _phoneController.text,
                                  password: _passwordController.text,
                                );
                                if (!context.mounted) return;
                                if (!success) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        _errorText(l10n, auth.error),
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              }
                            }
                          : null,
                      child: auth.isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : AppText(
                              l10n.signIn,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: AppText(
                    l10n.forgotPassword,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen()),
                    );
                  },
                  child: AppText(
                    l10n.signUp,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w700,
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
}
