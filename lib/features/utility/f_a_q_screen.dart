import 'package:flutter/material.dart';
import '../../core/localization/l10n_extension.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/app_text.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.faq,
      isShowBackButton: true,
      backgroundColor: AppColors.grayLightColor,
      // Tận dụng subHeader để làm thanh tìm kiếm đi kèm gradient của AppBar
      subHeader: Container(
        height: 45,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: l10n.faqSearchHint,
            hintStyle: TextStyle(color: AppColors.grayColor, fontSize: 14),
            prefixIcon: Icon(Icons.search, color: AppColors.primaryDarkColor),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: Icon(Icons.cancel, color: AppColors.grayColor),
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                      });
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          ),
          onChanged: (value) {
            setState(() {}); // Cập nhật giao diện khi người dùng nhập
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildFAQCategory(
            title: l10n.faqBookingTitle,
            questions: [
              l10n.faqBookingHow,
              l10n.faqBookingChange,
              l10n.faqBookingConfirmation,
            ],
          ),
          const SizedBox(height: 12),
          _buildFAQCategory(
            title: l10n.faqPaymentTitle,
            questions: [
              l10n.faqPaymentOnline,
              l10n.faqPaymentInsurance,
            ],
          ),
          const SizedBox(height: 12),
          _buildFAQCategory(
            title: l10n.faqSupportTitle,
            questions: [
              l10n.faqSupportForgotPassword,
              l10n.faqSupportContact,
            ],
          ),
          const SizedBox(height: 12),
          _buildFAQCategory(
            title: l10n.faqRecordsTitle,
            questions: [
              l10n.faqRecordsPatientCode,
              l10n.faqRecordsLink,
              l10n.faqRecordsLinkFailed,
            ],
          ),
          const SizedBox(height: 12),
          _buildFAQCategory(
            title: l10n.faqAccountTitle,
            questions: [
              l10n.faqAccountForgotPassword,
              l10n.faqAccountRelatives,
              l10n.faqAccountFee,
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFAQCategory({
    required String title,
    required List<String> questions,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.03 * 255).toInt()),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        initiallyExpanded: true, // <--- Mặc định mở (xổ ra) hết
        shape: const Border(), // <--- Xóa đường border khi mở
        collapsedShape: const Border(), // <--- Xóa đường border khi thu gọn
        title: AppText(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDarkColor,
          ),
        ),
        iconColor: AppColors.primaryDarkColor,
        collapsedIconColor: AppColors.grayColor,
        children: List.generate(questions.length, (index) {
          return Column(
            children: [
              // Chỉ hiển thị Divider giữa các câu hỏi bên trong (từ phần tử thứ 2 trở đi)
              if (index > 0)
                const Divider(
                  height: 1,
                  thickness: 0.5,
                  indent: 16,
                  endIndent: 16,
                ),
              ListTile(
                title: AppText(
                  questions[index],
                  style: const TextStyle(fontSize: 13.5, color: Colors.black87),
                ),
                onTap: () {
                  // Xử lý xem chi tiết câu trả lời
                },
              ),
            ],
          );
        }),
      ),
    );
  }
}
