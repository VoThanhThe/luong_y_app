import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import 'app_text.dart';
import 'app_button.dart';

class AppPopup {
  static void showRatingDialog({
    required BuildContext context,
    required String title,
    required Widget child,
    required String textNegativePressed,
    required String textPositivePressed,
    required VoidCallback onNegativePressed,
    required VoidCallback onPositivePressed,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: AppColors.transparentColor,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header màu xanh đặc trưng
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 20, 16, 20),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppText(
                          title,
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Nút đóng X hình tròn trắng
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            size: 16,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Nội dung bên dưới
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      child,
                      const SizedBox(height: 24),
                      // Hai nút bấm hành động
                      Row(
                        children: [
                          Expanded(
                            child: AppButton.outlined(
                              label: textNegativePressed,
                              onPressed: onNegativePressed,
                              uppercase: true,
                              fontSize: 12,
                              height: 44,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppButton(
                              label: textPositivePressed,
                              onPressed: onPositivePressed,
                              uppercase: true,
                              fontSize: 12,
                              height: 44,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
