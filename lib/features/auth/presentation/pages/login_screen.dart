import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:luong_y_app/shared/widgets/custom_text_field.dart';
import '../../data/datasources/auth_remote_data_source.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/f_core_image.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../providers/auth_provider.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/toast.dart';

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
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                AppText(
                  l10n.signInSubtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.grayDarkColor,
                  ),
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
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => CustomTextField(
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
                    onSubmit:
                        _phoneController.text.trim().isEmpty ||
                            _passwordController.text.trim().isEmpty
                        ? null
                        : (value) async {
                            if (!_formKey.currentState!.validate()) return;
                            final success = await auth.onLogin(
                              username: _phoneController.text,
                              password: _passwordController.text,
                            );
                            if (!context.mounted || success) return;
                            Toast.show.error(
                              context,
                              _errorText(l10n, auth.error),
                            );
                          },
                  ),
                ),
                const SizedBox(height: 30),

                // Nút Đăng nhập
                Consumer<AuthProvider>(
                  builder: (context, auth, _) => AppButton(
                    label: l10n.signIn,
                    isLoading: auth.isLoading,
                    onPressed:
                        _phoneController.text.trim().isEmpty ||
                            _passwordController.text.trim().isEmpty
                        ? null
                        : () async {
                            if (!_formKey.currentState!.validate()) return;
                            final success = await auth.onLogin(
                              username: _phoneController.text,
                              password: _passwordController.text,
                            );
                            if (!context.mounted || success) return;
                            Toast.show.error(
                              context,
                              _errorText(l10n, auth.error),
                            );
                          },
                  ),
                ),
                AppButton.text(
                  label: l10n.forgotPassword,
                  onPressed: () => context.push(AppRoutes.forgotPassword),
                ),
                AppButton.text(
                  label: l10n.signUp,
                  onPressed: () => context.push(AppRoutes.register),
                  color: AppColors.blackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
