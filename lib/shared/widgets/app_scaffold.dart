import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_gradients.dart';
import 'app_text.dart';

class AppScaffold extends StatelessWidget {
  final String title;
  final Widget? titleWidget;
  final Widget body;
  final bool isShowBackButton;
  final Widget? action;
  final Widget? subHeader;
  final Color? backgroundColor;
  const AppScaffold({
    super.key,
    required this.title,
    this.titleWidget,
    required this.body,
    this.isShowBackButton = false,
    this.action,
    this.backgroundColor,
    this.subHeader,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Chạm ra ngoài ô nhập thì bỏ focus và ẩn bàn phím.
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      excludeFromSemantics: true,
      child: Scaffold(
        backgroundColor: backgroundColor ?? AppColors.grayLightColor,
        body: Column(
          children: [
            Container(
              color: backgroundColor ?? AppColors.whiteColor,
              child: Container(
                width: double.infinity,
                // height: 104,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: AppGradients.appBarGradient,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        isShowBackButton
                            ? IconButton(
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 36,
                                ),
                                onPressed: () {
                                  Navigator.of(context).maybePop();
                                },
                              )
                            : const SizedBox(
                                width: 50,
                                height: 50,
                              ), // Placeholder để giữ khoảng cách khi không có nút back
                        titleWidget ??
                            Expanded(
                              child: AppText(
                                title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        action ??
                            const SizedBox(
                              width: 50,
                              height: 50,
                            ), // Placeholder để giữ khoảng cách khi không có action
                      ],
                    ),

                    if (subHeader != null) ...[
                      const SizedBox(height: 4),
                      subHeader!,
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
